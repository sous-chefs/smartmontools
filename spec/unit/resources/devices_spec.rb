# frozen_string_literal: true

require 'spec_helper'

describe 'smartmontools device selection' do
  step_into :smartmontools
  platform 'ubuntu', '24.04'

  context 'with mixed discovery' do
    recipe do
      smartmontools 'mixed' do
        devices ['/dev/disk/by-id/example', 'sdb']
        device_opts '-H'
        device_defaults '-m admin@example.test'
        scan_devices true
        scan_opts '-a'
        exclude_devices ['sdc', '/dev/sdd']
      end
    end

    it 'keeps overrides and exclusions ahead of the final scan' do
      expected = <<~CONF
        DEFAULT -m admin@example.test
        /dev/disk/by-id/example -H
        /dev/sdb -H
        /dev/sdc -d ignore
        /dev/sdd -d ignore
        DEVICESCAN -a
      CONF
      expect(chef_run).to render_file('/etc/smartd.conf').with_content(expected)
    end
  end

  context 'with explicit paths only' do
    recipe do
      smartmontools 'explicit' do
        devices('/dev/sda' => '-H')
      end
    end

    it { is_expected.to render_file('/etc/smartd.conf').with_content(%r{^/dev/sda -H$}) }
    it { is_expected.not_to render_file('/etc/smartd.conf').with_content(/^DEVICESCAN/) }
  end

  context 'with conflicting device selections' do
    recipe do
      smartmontools 'conflict' do
        devices ['sda']
        exclude_devices ['/dev/sda']
        scan_devices true
      end
    end

    it { expect { chef_run }.to raise_error(ArgumentError, /excluded/) }
  end

  context 'without a monitoring target' do
    recipe do
      smartmontools 'empty' do
        scan_devices false
      end
    end

    it { expect { chef_run }.to raise_error(ArgumentError, /devices/) }
  end
end
