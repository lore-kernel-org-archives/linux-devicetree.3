Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561227;
	b=JJ9LOXnJtYBGXV6LO88n5kuuh648ucbdKBXXUsbM3RADe5sLA1hXhYL9m9KdqE1+64bS
	 nC6Vv/xbhZf5qulypgGXXYwCHpgDeOPeQrrEQRac29t1Mz823Ug5taQqHcP77Dl+EQiA5
	 l9Nrpm29VRHBA91+0NcQgf4fZjR12wh5tNlotyUK6T3AKZsui8F34V4/PJLphvL4ENBop
	 Py/c21d3Myew7xEmy1S5J/a2u96VtxCIrYaQ2+7FjXm7ZRTjQIWM6DUy87cw2McPQUCJC
	 Kmnp13dc3VRrbWXANu4PMq1ryfEpy3izteQkSZPqDiEulMVOjzQs69ZKzPsjdtiCH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
	b=2+ib4XS7JkNCQwn1mgTgoSAuo8ef687TUkexfvPHmdK1HkHora+vCVuvTHiim3sUvXiU
	 t5AGdBLb+mYE/9FCyzP9zSeG7nwLQhMwAPoEso/4/xmD0YHGQ33zfcBHTjPWAluSEAFWD
	 TtD/os8dkz29BcdlNoCz65JBKtWKrfSllPxfp0ja4TIhk04GYIBSHETbkSG0pwKQLyems
	 2MNr2h1Z/55Jn7QXmL4R4pxf3HwAwiA68FrVX95iuqEBCektAKeqazybutHYVHMVxFEpQ
	 AMDckNfDpgcA0TSAoI6SFDJdQGGz4ondvQjbCa3W08eiEOtUDeY3v45oHhG/yZmKItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCBF606B21D
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCBF606B21D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so12770305e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561225; x=1799166025; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=CuHBQcO9FiSI0kDizDzqxEUMxlCgdnQbHpSMtHIs8nr5SPxF9gk/JcumQNuAAnEeV7
         ZRxa31FOQNi/O+cjUUz3zG4Ge7aPtkFjjgAvtVMOSBvfO+ws2VRaOrlU28CT2ax4ugj/
         ibQtn4Z7TE/2s+JCKESnB0laApmDADOiwaQeY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561225; x=1799166025;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=blo0kpwKu/k1fIeQ4LzcxLiHW0NlmqgsjxZEPRajGItaYgiRTSQn9Kik7aDs4m56Gz
         tNyH0pvUZ68mkuvc+7b+7ToHWAHxdewmX8hV+essQdF+dUkJklgD85fIQYZeVJJ+e4hD
         77NDcSEta4KGfp98B3chj+GqMay5UXvbJdE/Sr5pB9+C9wh/CJu5aUjZ3YHX4i7Jm2XL
         HvGkb6kRzT1LFb8P9YbY5Adj5B6q/NhS5VXxK75h0BTmC3Uawbv4jCdZgU/Wp9EZ3D08
         45uqFoJcDox2jTVOaOvvhvX497gSSuv0rlIdNVcVdDT/ceosjx+1vy2RtHtFv2nZUzAs
         8NYg==
X-Forwarded-Encrypted: i=1; AL+hErF52dYnFd0NZYJOmKxEkPPvSGPOtinBRlb/0MjFyh28vnZy537u+N1BXj84TbKRxnyFqDgR0u8ovX7k@vger.kernel.org
X-Gm-Message-State: AB4q+uEWJMKSsTR/T5ehjA2CCg9ekGSI7Ntsb+EcovO9JeVekLGhA0bA
	C7K7slOtjONWKqXlffa2mNp+ov7T8XTGcHk3VSyZGg7PxYU01oOU/Moi9rF1crkJqVw=
X-Gm-Gg: AZFdTZcRWcvIyNTEVbwApbt+tW+oxu5V+jr23771hS5Fg9ngIv5YNP5axEB+TUJONJD
	sThIODCFZzlQra9zlOpxE/gt7cYSdrmHMpuSzfWn6kvZbUEorHL2hT00ijI5ppUTPRcXpjNWb+S
	9CLO+ROKDktpOVmq/GHQmunUUvyN8RZVQv4aCBVyjjNTcoykrdCa5nvTUGkoxnA1udzQmxg7vLE
	ShNnqviRcik/SRfC3umddTH7CazTrpbx3v2Vt2CrcCeXexUZzIrjDkrc9UmTZThDL0yWAc92n3I
	RYWjNZ4fLM7+JCllVB/8VpJS9jbBnGnFgcpFeDs1JJHqp5QMghooD+sFEy4/tQ719tqGnIN4QF/
	EtqL7LnEgHSsdDu6JRQED6pCSshFDWoj5Ds7yxLPQCiUOzMaxoJ+2V7g6Qz7RGYg1DIJpdKjx4r
	utEUz76wpH8StaTyR8V+6D7EW3tSyeQEVd4RKMOaH26IJTfHDIjfyeiwrYceOwMoHP6E6FC7VuE
	SyV5unxjCQPLNBewRNXyVvQ8T0LUQyCkawav4gum15oliU93QCCpn/1aC0P1jcISHPI7B1IEPAN
	kIZIFggxkpWjnEdFq5QLd7Ca5eK+h49pShiRmx/pPg5vOdQF8JR3j3PfodQtmf4pBK8sLbvYRO3
	DKG4cDOc/oPp+5N3boHXvu9H6MzQjuCs1hZKKVy+/UeGM+fJ+fZ9Pq0jz6VNKLvlhuk6wLjJXTa
	KL5NZUVpcJLZGBvU519xjMUTemWi0CAEa/WFx6o2zQFXtHZH0zVOasFD4RXaB1AQoZkg7z9my7F
	QjyFS0FTHSe89L9iS86cenOwHwiHJ37gOs=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr289135845e9.16.1798561224785;
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm797094925e9.12.2026.12.29.08.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v4:

- Count the sessions and files once at boot from the metadata handed over,
  so the counts are there before the first open (Pasha)
- Report a handover as failed when early_init_dt_check_kho() or add_kho()
  gives up on it before kho_populate() (Pasha)
- Set up the files from luo_late_startup() and kho_init() instead of
  separate initcalls, and only build them with CONFIG_SYSFS (Pasha)
- Rename struct luo_incoming_stats to struct luo_incoming (Mike)
- Count memory as preserved as soon as it is reserved (Pasha)
- Turn the states in the ABI files into lists to fix the htmldocs errors
  (Pasha, kernel test robot)
- Clarify in the ABI files what "revived" means and what the counters and
  sizes include (Pasha)
- Skip the selftest when LUO or sysfs is unavailable, and also check the
  counts before the first open, a repeated retrieve and an unknown token
  (Pasha)

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v3: https://lore.kernel.org/r/cover.1797802756.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  31 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  57 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 arch/x86/kernel/setup.c                       |   1 +
 drivers/of/fdt.c                              |   4 +-
 include/linux/kexec_handover.h                |   3 +
 kernel/liveupdate/Makefile                    |   3 +
 kernel/liveupdate/kho_core.c                  |  44 +++
 kernel/liveupdate/kho_internal.h              |  16 +
 kernel/liveupdate/kho_sysfs.c                 |  65 ++++
 kernel/liveupdate/luo_core.c                  |  16 +-
 kernel/liveupdate/luo_file.c                  |  17 +-
 kernel/liveupdate/luo_internal.h              |  49 +++
 kernel/liveupdate/luo_session.c               |  11 +
 kernel/liveupdate/luo_sysfs.c                 | 131 ++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 306 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 22 files changed, 780 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0

