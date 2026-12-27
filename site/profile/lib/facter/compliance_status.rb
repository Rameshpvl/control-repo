Facter.add(:compliance_status) do
  setcode do
    ssh_config = '/etc/ssh/sshd_config.d/99-fincore.conf'

    if File.exist?(ssh_config)
      {
        'posture' => 'managed',
        'deployment_tier' => Facter.value(:deployment_environment)
      }
    else
      {
        'posture' => 'unverified',
        'deployment_tier' => Facter.value(:deployment_environment)
      }
    end
  end
end
