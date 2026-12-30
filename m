Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622371;
	b=ghO9IFL+NEnX+1tQJdOY1dpJRCrgm9ueMNAfYsJGguqKTOPFIjvtg122tNjZKPddQq+a
	 vBLaYyXyBb+OwUpVM81NhMbapjmA7mYlGZP+ATPILsWEO7X74wIVrAWUg42gEbCEccvSk
	 yCjVF31CQj5vcARIDFVRrCPuXQIV1FkJlveqDWIyYs29DcV1wrW5TqqwCxBF5Ipaj+3lD
	 ZZrhLKK4B2oYT3ttwPvJ03kUKReVmpraFmkgUArOAe6w/vGLZdrDPs7loypgqfcajH/mI
	 WmsRFIFamPNsXY3h7AQVsdNJm/nxLVp3wTBA08BLQJ/mxi7CsAdCMbXk1sYynwBMTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
	b=LBdgPJ/UcTHOarZyZDYdcP1+srBGDMFXHYtBGLabLnT2gclDViiQALOJ1tnl18V3HRHx
	 uVIy/TS/uECq3HPCDuLLUyPZ/NFstgguNZrGnGF3owdo9dU3w6wcyiAyFpNZ06HpsT3sn
	 VuWl+3hQ8nKZoLidO0J1BjjX/UtKVIlgVASBq+HSNh9vGn+uWO8yQQUBJAd5KuC4pW2G6
	 GJs1gR0Hyfh/Ty0JlbP4jSi35gjNuWaMsyaOgx6GHr6PnOoHVGkkdHCD5W6cnhaWbgimI
	 AWQtNZ4sAUKcXTI2wWVOwNGzo37A4VWbXMKTm8GZuvM+4R7xL9m3cKQSS+wBqu5jmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJ3+1un0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C8tXS1SZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CACB606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CACB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJ3+1un0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C8tXS1SZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
	b=bJ3+1un04rCfxbZJgeHJ31pjy+20HeJGncKQzD9tl06WOOuxPORlO/0n0f4ammfy0sVtkb
	4kueKGe/zZdfp6kNrqNAKaW+LDStbVWclqcHaXqVFH9T6Ln2+S7uZ7rAFBgyFTAwIzPPQn
	g4xVYzXO2mEPI2NY2UwMBOpZ/GHGlA0=
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-482-W4glOmtsMaq6dL2wpX5t1w-1; Wed, 30 Dec 2026 09:19:28 +0000
X-MC-Unique: W4glOmtsMaq6dL2wpX5t1w-1
X-Mimecast-MFC-AGG-ID: W4glOmtsMaq6dL2wpX5t1w_1798622367
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so4335997a12.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622367; x=1799227167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
        b=C8tXS1SZitKwxxdYAuGJ3cygdyg7PUMqLoVjfr4aeXkzKQdq/TOqup7es7mU+TxuHW
         chS8UOa8ksiSI8Tm3Q28T8IDnHcPc/CJQvyqtBsma4fTT/RFg6R1aGyWCbk9pBP8kBnV
         lRTG0Gv1BQCT0Zw+CO0FFmqDRgXkgi9sm+PzjXHnlxoRP21yP/ZcRgs37wsUrWD5N102
         QPc++DRHzUSuWvDs2fiOYiuqUOX0n6z/d2rWKtXOCl/aspPlE04ddGEESyimKsu+lkHV
         uXjCIFeR44iRv0OlW8PLCcSHsyNu6/oDIE9q/mYHzKxDQ9EtDCUMv7FBBSQJb9NJl2Q5
         5yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622367; x=1799227167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
        b=IsKBlG8xsKtmmjYeg0B53l1Pfod7b73lSxQaiI+uPcRIuKsdRonnWq1mKXyZhB2Dyg
         LT2bHPXjxe1WsJ5psNY02BH/UC70fAqvj68//rA4eBmRD1GtFOEOXzn4qvznvk58uN7j
         aFjv/5y0ebCZaq14RlwI8L+ThBnWJqlTZsh+oT23JpkN9nOfagTOxOSNQak0gpv2+D7m
         IYoJQzX0anuHRFvS2CAEtEk/NKCW+zbzfvSfmwj/hxKTYL0y/EQJkHrY4POztmjobjDe
         6MtCHf/9VuQQ9RglmZAtu3QgpHnBxF3xmn6goLl82d1WpWo1FPSzmY1PUQT8u2sgUyTc
         Pguw==
X-Forwarded-Encrypted: i=1; AL+hErEYPL+fpd0hKjBgxFxcF5R9KGtRxzWD2GIdwOjdRT0zB7ufWaN6DnF8c5UNQkYK8LusPwOLqbprnIoy@vger.kernel.org
X-Gm-Message-State: AB4q+uEFfjdgHO0/WLY4ny2UvfuLRgwcyJ956KTWW/LEjvSzTHZ8YQkY
	dCxVto2D+YS8ubCzmI5MrYN5NO0/hvOSDwR3IxZciMJVAtTgpoZLm5gZzqUj4Ug/AhYgCFRoHGD
	HQAe+q6MOdXXx2MsPAXMfj61I8uNzjAwVjR+2JI4i5A102xORAv3gimzkWy230XM=
X-Gm-Gg: AZFdTZe04IGsehODcGhtRRvUpCib1IT4JJV7SzQjv1WJyBD0ZIEbTkc4yuM3x/J+z7b
	4/K/ete9JWuD5fGfTKD3O2ZebMkIiguCaMNQwDXZSuk7gh1n9rYesjHPXcQLuoZ7bun2DlIqMau
	gHOTPUqqiSYoOB0I8N8qnxCVuS9uMW5UTsPb1Q9uv3ZHxX/E+6CZ7Gy+w527uRD/AmlLjx1DSE0
	kpMR8Uy9LoGeCjtPuwFVafI4GubmZ/eHjJ+ufKENwZGUTfe7Viz58N0JxGlH+W4/oJJNIC9HCxk
	W16xwH2p6rYfGlgCypzLmuYCj6oibdni+qkeZ/sSt5+0slEho/7u3cQDFMzsqK30rLVhw44EDh+
	izqxn6hAOlhGYeCMn1vVVCZMdAC7hJouax4dSKSsLusDuIU1Kr7byyYdYC1B7aWD5+GsmbpWV84
	8i66H2HqMP1qosfvWqrPt0MCI8ZcwZ7NRfub8lAn3Nuv57UZLNfdibsa4=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22607327637.60.1798622366759;
        Wed, 30 Dec 2026 01:19:26 -0800 (PST)
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22607296637.60.1798622366259;
        Wed, 30 Dec 2026 01:19:26 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23610470a12.8.2026.12.30.01.19.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:19:25 -0800 (PST)
Message-ID: <7ed410b2-0245-4206-98c8-30b2776bcd99@redhat.com>
Date: Wed, 30 Dec 2026 14:49:16 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Check that each retrieve is counted while the session is still open.
> Finishing the session should count its unretrieved file as dropped,
> while a file in an unclaimed session should still be held.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  tools/testing/selftests/liveupdate/init.c     |   5 +
>  .../selftests/liveupdate/luo_handover_stats.c | 246 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
>  5 files changed, 255 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c
> 
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c66652..78a4419ff610 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -2,6 +2,7 @@
>  
>  TEST_GEN_PROGS += liveupdate
>  
> +TEST_GEN_PROGS_EXTENDED += luo_handover_stats
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index fb08bd58b9b9..31bd8f0ec3a9 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -37,6 +37,11 @@ static int mount_filesystems(void)
>  		return -1;
>  	}
>  
> +	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0) {
> +		fprintf(stderr, "INIT: Failed to mount sysfs\n");
> +		return -1;
> +	}
> +
>  	return 0;
>  }
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> new file mode 100644
> index 000000000000..4c23ad0c140d
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -0,0 +1,246 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
> +
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <libliveupdate.h>
> +
> +#define LUO_DIR "/sys/kernel/liveupdate/"
> +
> +#define SESSION_CLAIMED "stats-claimed"
> +#define SESSION_UNCLAIMED "stats-unclaimed"
> +
> +#define MFD_RETRIEVED_TOKEN 0x51
> +#define MFD_DROPPED_TOKEN 0x52
> +#define MFD_UNCLAIMED_TOKEN 0x53
> +#define MFD_UNKNOWN_TOKEN 0x54
> +
> +#define MFD_RETRIEVED_DATA "retrieved before finish"
> +#define MFD_DROPPED_DATA "never retrieved"
> +#define MFD_UNCLAIMED_DATA "session never retrieved"
> +
> +#define STATE_SESSION_NAME "handover_stats_state"
> +#define STATE_MEMFD_TOKEN 997
> +
> +/* The first open starts deserialization, so read these before it. */
> +static struct {
> +	int err;
> +	char state[16];
> +	unsigned long long sessions;
> +	unsigned long long files;
> +} before_open;
> +
> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	char path[128];
> +	ssize_t n;
> +	int fd;
> +
> +	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		fail_exit("open %s", path);
> +
> +	n = read(fd, buf, len - 1);
> +	if (n < 0)
> +		fail_exit("read %s", path);
> +	close(fd);
> +
> +	/* A full buffer could hide the rest of a malformed value */
> +	if ((size_t)n == len - 1)
> +		ksft_exit_fail_msg("%s is longer than %zu bytes\n", path,
> +				   len - 2);
> +
> +	buf[n] = '\0';
> +	if (n > 0 && buf[n - 1] == '\n')
> +		buf[n - 1] = '\0';
> +}
> +
> +static void expect_state(const char *state, const char *expected)
> +{
> +	if (strcmp(state, expected))
> +		ksft_exit_fail_msg("state is '%s', expected '%s'\n", state,
> +				   expected);
> +}
> +
> +static unsigned long long read_number(const char *name)
> +{
> +	unsigned long long val = 0;
> +	char buf[32];
> +	char *p;
> +
> +	read_luo(name, buf, sizeof(buf));
> +	for (p = buf; *p >= '0' && *p <= '9'; p++) {
> +		if (val > (ULLONG_MAX - (*p - '0')) / 10)
> +			break;
> +		val = val * 10 + (*p - '0');
> +	}
> +	if (p == buf || *p)
> +		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
> +				   LUO_DIR, name, buf);
> +	return val;
> +}
> +
> +static void expect_count(const char *name, unsigned long long expected)
> +{
> +	unsigned long long val = read_number(name);
> +
> +	if (val != expected)
> +		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
> +				   expected);
> +}
> +
> +static void expect_counts(unsigned long long retrieved,
> +			  unsigned long long dropped)
> +{
> +	char state[16];
> +
> +	read_luo("incoming/state", state, sizeof(state));
> +	expect_state(state, "deserialized");
> +
> +	/* Three sessions, including the one carrying the test stage. */
> +	expect_count("incoming/sessions/count", 3);
> +	expect_count("incoming/files/count", 4);
> +	expect_count("incoming/files/retrieved", retrieved);
> +	expect_count("incoming/files/failed", 0);
> +	expect_count("incoming/files/dropped", dropped);
> +}
> +
> +static void read_before_open(void)
> +{
> +	if (access(LUO_DIR "incoming/state", R_OK)) {
> +		before_open.err = errno;
> +		return;
> +	}
> +
> +	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
> +	before_open.sessions = read_number("incoming/sessions/count");
> +	before_open.files = read_number("incoming/files/count");
> +}
> +
> +static void expect_before_open(const char *state, unsigned long long sessions,
> +			       unsigned long long files)
> +{
> +	if (before_open.err) {
> +		if (access("/sys/kernel", F_OK))
> +			ksft_exit_skip("/sys/kernel is not available\n");
> +		errno = before_open.err;
> +		fail_exit("access %s", LUO_DIR "incoming/state");
> +	}
> +
> +	expect_state(before_open.state, state);
> +	if (before_open.sessions != sessions || before_open.files != files)
> +		ksft_exit_fail_msg("%llu sessions, %llu files before open, expected %llu, %llu\n",
> +				   before_open.sessions, before_open.files,
> +				   sessions, files);
> +}
> +
> +static void run_stage_1(int luo_fd)
> +{
> +	int claimed_fd, unclaimed_fd;
> +
> +	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
> +	expect_before_open("none", 0, 0);
> +
> +	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
> +
> +	ksft_print_msg("[STAGE 1] Preserving two memfds in '%s'...\n",
> +		       SESSION_CLAIMED);
> +	claimed_fd = luo_create_session(luo_fd, SESSION_CLAIMED);
> +	if (claimed_fd < 0)
> +		fail_exit("luo_create_session for '%s'", SESSION_CLAIMED);
> +	if (create_and_preserve_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				      MFD_RETRIEVED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	if (create_and_preserve_memfd(claimed_fd, MFD_DROPPED_TOKEN,
> +				      MFD_DROPPED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_DROPPED_TOKEN);
> +
> +	ksft_print_msg("[STAGE 1] Preserving one memfd in '%s'...\n",
> +		       SESSION_UNCLAIMED);
> +	unclaimed_fd = luo_create_session(luo_fd, SESSION_UNCLAIMED);
> +	if (unclaimed_fd < 0)
> +		fail_exit("luo_create_session for '%s'", SESSION_UNCLAIMED);
> +	if (create_and_preserve_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
> +				      MFD_UNCLAIMED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_UNCLAIMED_TOKEN);
> +
> +	close(luo_fd);
> +	daemonize_and_wait();
> +}
> +
> +static void run_stage_2(int luo_fd, int state_session_fd)
> +{
> +	int claimed_fd, err, mfd, stage;
> +
> +	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
> +	expect_before_open("pending", 3, 4);
> +	expect_counts(0, 0);
> +
> +	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
> +	if (stage != 2)
> +		fail_exit("Expected stage 2, but state file contains %d", stage);
> +
> +	/* The retrieve must count before the session finishes. */
> +	expect_counts(1, 0);
> +
> +	ksft_print_msg("[STAGE 2] Retrieving one of the two memfds in '%s'...\n",
> +		       SESSION_CLAIMED);
> +	claimed_fd = luo_retrieve_session(luo_fd, SESSION_CLAIMED);
> +	if (claimed_fd < 0)
> +		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
> +
> +	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				       MFD_RETRIEVED_DATA);
> +	if (mfd < 0)
> +		fail_exit("restore_and_verify_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	close(mfd);
> +	expect_counts(2, 0);
> +
> +	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				       MFD_RETRIEVED_DATA);
> +	if (mfd < 0)
> +		fail_exit("second restore_and_verify_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	close(mfd);
> +	expect_counts(2, 0);
> +
> +	err = luo_session_retrieve_fd(claimed_fd, MFD_UNKNOWN_TOKEN);
> +	if (err != -ENOENT)
> +		ksft_exit_fail_msg("retrieving unknown token %#x returned %d, expected %d\n",
> +				   MFD_UNKNOWN_TOKEN, err, -ENOENT);
> +	expect_counts(2, 0);
> +
> +	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
> +	if (luo_session_finish(claimed_fd) < 0)
> +		fail_exit("luo_session_finish for '%s'", SESSION_CLAIMED);
> +	close(claimed_fd);
> +
> +	expect_counts(2, 1);
> +
> +	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
> +	if (luo_session_finish(state_session_fd) < 0)
> +		fail_exit("luo_session_finish for state session");
> +	close(state_session_fd);
> +
> +	/* Finishing the state session must not drop anything. */
> +	expect_counts(2, 1);
> +
> +	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	read_before_open();
> +
> +	return luo_test(argc, argv, STATE_SESSION_NAME,
> +			run_stage_1, run_stage_2);
> +}
> diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
> index 834da0594fd7..4f99a8160c85 100755
> --- a/tools/testing/selftests/liveupdate/run-vmtests.sh
> +++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
> @@ -16,6 +16,7 @@ failed=0
>  skipped=0
>  
>  TEST_NAMES=(
> +	"luo_handover_stats"
>  	"luo_kexec_simple"
>  	"luo_multi_session"
>  	"luo_stress_files"
> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
> index 70a8d978077a..eaab277eb978 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh
> @@ -150,6 +150,7 @@ function mkinitrd() {
>  	cat > "$workspace_dir/cpio_list_inner" <<EOF
>  dir /dev 0755 0 0
>  dir /proc 0755 0 0
> +dir /sys 0755 0 0
>  dir /debugfs 0755 0 0
>  nod /dev/console 0600 0 0 c 5 1
>  file /init $workspace_dir/init 0755 0 0
> @@ -162,6 +163,7 @@ EOF
>  	cat > "$workspace_dir/cpio_list" <<EOF
>  dir /dev 0755 0 0
>  dir /proc 0755 0 0
> +dir /sys 0755 0 0
>  dir /debugfs 0755 0 0
>  nod /dev/console 0600 0 0 c 5 1
>  file /init $workspace_dir/init 0755 0 0

-- 
Regards,
Mukesh Pilaniya

