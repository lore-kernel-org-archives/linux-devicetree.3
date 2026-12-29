Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561269;
	b=HSA7j2nZCsgTjMMoi5NCtImnEjy7BkumSOs+Qu2dEd1mHni4oCnLG8IDowzaOY/s/f1I
	 RSj39ml3IefEKselLVddqYfyYKNtGNG7m7Sxgrmu/RYh16DoVt7VlZrY01iwOoGkO6sqg
	 WF7f1d4Qk4DIQbe4Q/tylzhILF+04x9I2lgtMCFzRhmYe2y0tPOHVLIYadUXH/p6UvQKa
	 1+k3iZ/rClDK8MausWwiCOL1O4sT9CA1VX9WbhMVo8d6vsr7MyzqKcyFsKmV0MJgflst9
	 Ra1BFphlW8/OVo9ANd6VcBeS3LidlYKfSwxFLqTdEgcvF0QaFpUi1w7J+wV4paeuoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
	b=KHVQVecBFNxf5BwAbYqSKJtSXKXcbYQE3ZwBjHzuVbBhOPla00bmUiMqq3wMY13lpUfz
	 0KmU0nzwkb79VzOv99K3etiPc9QwSNe1sLyYyRUT6rjYWIx5bPubI8PiSjLdzwhESlem8
	 A/XUmojzcoN2mSU3YjXRAYu1dUq2MIOVH4JN4fJ2TdU2hpQmiO8sVTN9wWQHRS775tN9x
	 eiQbPZcKON/OXoERKnBvjXTAZIKtPvC51EzAQq8Bhu76JkM5EzNkVCdoHMgnl1jUJHXVT
	 il4MZSrRIG2Q8o4XRktKxOcW3VOmdngGClBA2ClH0LVnlx9aJPN3KfRUHPjmu1R38DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eXM7icrG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791E8606D664
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791E8606D664
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eXM7icrG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso41571185e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561268; x=1799166068; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=eXM7icrGL7vNUzfs+jMIttuXgYG+aPHrw4e3QhKoyjSvGveXnSl5c8wA9YJB+NCN+w
         FvYb/eTZ7Q0TL6O5N6RDcVBDTvmBMCWGb8bs7/m2XQHWX4Y5ONeM79sWwf1Ic3CXR+Pt
         x/U8y8caq19mh4hu3reDBIpnx7Q/Pj36bVaGM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561268; x=1799166068;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=HrOftHwFjk0dtPEkGvldJhtud3k/GGXP3NVZJ8Q+BF9Lfg+mmOLQ4HKUd1r4bfUNAI
         3MKuIn5vF9wr2kKJarBU56J+ia5C+tDxhxmU/TrSNxwQJwQ5ADSZe7k7PSeZz0VEcXWc
         ALB079/4xLwoeIEegj8PiYhCxczJ3WhhfzaSnZILgIPz+JaFPUNzWhQI9Ktet5NuTaCd
         FSTzIggUGKKQYHFEsem3btLpIL355wiNXuzDWHjWPZ96aoipmGgN5YHb+4+OhD2Ed85j
         RaDCqfph3HgHx2tgPpETF+Ga9XlXv+jJNXbNVF09GzyDAoOfReNUYVSNLm3mbEr7IyIQ
         1BRQ==
X-Forwarded-Encrypted: i=1; AL+hErExhQ5ObD7ldIxcH+rqWytoFL3gQnOUD6t4uu5R6wQqIu7pPxfMO/KuTwHdlnQW6S8hFD527kZLp4uX@vger.kernel.org
X-Gm-Message-State: AB4q+uE+VriPN7YL7U/lsQ7wLLUkuCCMjG2roxo7EC6T77pDtHaSiGnv
	X+OkX00Wa4CtMpojClf2mHcXCUY2emFfrOJQvgujjPx9epnzLH0i3MAPq7tW5UkwvjE=
X-Gm-Gg: AZFdTZfRMtQuFk3eKT7zqf38cBqytsWKnyacskF05697lPNYEfMVV/DKiyPOZ+7jIQn
	n7pWPCToEHT6pDX0pfIaR6Hepih3U8ZtpKXWP/DxXObZr/ijEZ4cKAyFPqE5UkY4NRlq0JF72pJ
	jauAoA48GpTAsidQF5owFbJi+hoN/ehLPD2XQhD8g8Qo44G44F7Pi6J5wNEvy7xEHq59QiHAa9k
	+oTMEFXUkgyq1i/RwnBLUMQoZBJE1rKPtgT+uJ8WxQukfoqpLJiSHmV9zvFG98F7FpDC6/Nvr1Q
	UIN6WCax1sUWDa/Mb/wkviVUJm/ZflnCBNKGut9qxO3gw2WTZy/MQ4Cv+dKib6DJbJtGXqngQ3W
	JJXTnt56OAVvU0ibwctr5C2s6D38cZVjiwjJ9bcXmWHM++BotYM0dQNODwiDPE7bla4LULEjUzH
	p97VIiA4b8kHxz6tymsUHtP8xcMFV74njpnBiUKjOR531FFB7OfZ3uburiAfeCcV4MeO6uPlGDQ
	0AbWv4Z/VxkF6lHgdcMmMNxhTI3tWeJDXQQfq06Zgx8pzZmkDj/wYj4NF20klzifLIRTYVN2hCC
	9uYVRXw5aDpGb6OtRFUNueO7kzih8cYtcqiBByE0picqt4FhEWA4kyYs0AEcDr/Bupr5iTWK6EV
	TPUPooRRJHRyXy6qZV3LuX+r6Oxhsnm0QYfXaHwo3sDOdLGq3jbDNfx3V7dzvPETXgL296zQ/uQ
	+udPFiyScq4Jm6z9jGx7WUFCqdCCvVum+rxBaCsgJZvPd94XYzFdSkmlZ0PD8XpK2zA/OLeKB/d
	j2p4XPSFek8
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr417143155e9.19.1798561267773;
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm580215715e9.13.2026.12.29.08.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:58 +0000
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
Subject: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index 4c23ad0c140d..8e6ca20448b8 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -34,13 +35,13 @@ static struct {
 	unsigned long long files;
 } before_open;
 
-static void read_luo(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	read_sysfs(LUO_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_luo(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   LUO_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(LUO_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(unsigned long long retrieved,
 			  unsigned long long dropped)
 {
@@ -118,8 +150,8 @@ static void read_before_open(void)
 	}
 
 	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
-	before_open.sessions = read_number("incoming/sessions/count");
-	before_open.files = read_number("incoming/files/count");
+	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
+	before_open.files = read_number(LUO_DIR, "incoming/files/count");
 }
 
 static void expect_before_open(const char *state, unsigned long long sessions,
@@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
 
 	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
 	expect_before_open("none", 0, 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, err, mfd, stage;
+	int claimed_fd, unclaimed_fd, err, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_before_open("pending", 3, 4);
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
@@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.98.0

