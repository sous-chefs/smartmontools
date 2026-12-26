# frozen_string_literal: true

require 'spec_helper'

describe 'smartmontools lifecycle' do
  step_into :smartmontools
  platform 'ubuntu', '24.04'

  context 'configuration only' do
    recipe do
      smartmontools 'managed elsewhere' do
        manage_package false
        manage_service false
        manage_defaults false
        manage_run_d false
      end
    end

    it { is_expected.to create_template('/etc/smartd.conf') }
    it { is_expected.not_to install_package('smartmontools') }
    it { is_expected.not_to start_service('smartmontools') }
    it { is_expected.not_to create_template('/etc/default/smartmontools') }
    it { expect(chef_run.template('/etc/smartd.conf')).not_to notify('service[smartmontools]') }
  end

  context 'configuration removal only' do
    recipe do
      smartmontools 'managed elsewhere' do
        manage_package false
        manage_service false
        manage_defaults false
        action :delete
      end
    end

    it { is_expected.to delete_file('/etc/smartd.conf') }
    it { is_expected.not_to remove_package('smartmontools') }
    it { is_expected.not_to stop_service('smartmontools') }
    it { is_expected.not_to delete_file('/etc/default/smartmontools') }
  end

  context 'with pinned version and restart' do
    recipe do
      smartmontools 'pinned' do
        package_version '7.4'
        config_change_action :restart
      end
    end

    it { is_expected.to install_package('smartmontools').with(version: '7.4') }
    it { expect(chef_run.template('/etc/default/smartmontools')).to notify('service[smartmontools]').to(:restart).delayed }
    it { expect(chef_run.template('/etc/smartd.conf')).to notify('service[smartmontools]').to(:restart).delayed }
  end

  context 'staged changes' do
    recipe do
      smartmontools 'staged' do
        config_change_action :nothing
      end
    end

    it { is_expected.to enable_service('smartmontools') }
    it { expect(chef_run.template('/etc/smartd.conf')).not_to notify('service[smartmontools]') }
  end

  context 'default reload' do
    recipe do
      smartmontools 'default'
    end

    it { expect(chef_run.template('/etc/smartd.conf')).to notify('service[smartmontools]').to(:reload).delayed }
  end
end
