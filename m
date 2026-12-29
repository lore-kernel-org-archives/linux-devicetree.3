Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556724;
	b=La84AV1LLA38t7UWGx1pBZqKWFIQONevDnmCPBsUqZ5oCnnauTTO8W7Co3GogEQC4tAS
	 O36kYSZ6GqVVhhIO36pbsfOziwxisy3r7xIkZUEVif3z9ATaONAgCb6XsDdgmdo5ez3Ot
	 PnDXKnzFXfg4J5tvF1ihQLy57Dy1SSnXIbTn0zyiF2wiJrWadWEFyDXlqkIziCb5VV00A
	 UXLGdYvXw3bwnXAWsAH+V9Cl24rQbBT08r1I8S3jAIzRCFEy+cIpYtOgSHPCPePHtRY6a
	 6oS/d9rA+hK9vEWE8USwsNXaG6sZMpjVh7/EsaHv7eCTxs32MNxE2n+I3GwD3e1heyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
	b=POJOxqBaMCUyBDwFBc5UKAZvDOYh3yCIt1lZ2N7wG2bF7kUyH+zh3sd7UaD0zI/UgVgr
	 zU3pqnM1lefOW2NA+wyRqTfIvEHi6RnRXWIZc35s1gWhFKYbulDSXfR/1GsXG2tY/EGPw
	 AFXm9CLLp+3gL5qjGgCzIswcKFedaYW2vxGK4VKdWkYqtop6Ty/aRrlWooJVXlAUL1HC4
	 HFv38inszO7rmu12xbrhMNfud1S1UwXwPCYlOAOPYcd6fhCcbeX73IkI6pR5cwJPqc7au
	 Eg237T6iNbf/AsE5uk/uEqgu5m/6HZU2/4aJzs13VAk7UrXzTfH8m/IcpXhr9lgKORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPviVDso;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C364606A68B
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C364606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPviVDso
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so39173755e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=hPviVDsoe1FfU7uDWP/v6ldq8BFWGLLH2yHD0mcvXjRk+N+gVuoGMT9Ic6P+LOukx9
         gRYDVlxrxNTH2PBy6xYN1mQ/CH1TSx2wqhaa83r3+YtIl/5n6rwtzTPV1116WGdcATJ8
         +3/1Tk863wFhxK3c/Q78cHUVTiXp1Q63MAq77Fo3tQicu/dEtfAbA/iLLJ4yDJIbYJjf
         wFQOvqzZCWhlWrnRGXqMWfFlXT6QruA8YNgtbhBDknpcuDdEfzZMwzeFkM5+apCRqtaP
         fNIkYNVwScg8qbAocycM9LDFpGEptnw09Nt5kZ3tA83Ds/K+6Lku2aJ6KQjliqYAiZmT
         TAqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=Yu71+ZH6hr0ggRqO7XBy5gtf9VYKuvD3PHg7L64D4a2I20GLYnhYbdCdjH6eQsJu5N
         T12jl/jk/w4UxmepQAj+dOjJeoM3xXLFdNC4hMvBmBtdoBxk55PwnAeShaOJmzuXLK0V
         j184Fy7tEE4ompz8V9+YZzdAdtOfXjUjxoMrpxWIJZwo1T7wvgM8DUeJtIvkGcvfFotG
         brGj2OhMXirwDRxtSr7ZHijGFX6Tvtt3CL3aHRlWoxddV4S+xitONx4eEUwpTTTxhOTk
         SnwhAnTBDntNuRqEbxbhP8qlQutTCO2r/wYfLEneXuPMBJ7hN33lk0ChpHuVX2nmOpX5
         jcZA==
X-Forwarded-Encrypted: i=1; AL+hErFIYSx6hgJPJi7ltCv799SD1qVzHSs5tMLb5IHeJGpLMB74ThaOE2mH3/bBDrjJb+YufaIbFCOBNe0n@vger.kernel.org
X-Gm-Message-State: AB4q+uFLntPdMHRdImy9+545Rh0lZhRX8RXmW8fGM8xIaTrVMGeetn4w
	aLIepjhnBZrJVehVbOATsTgeYExgRtKf9BTQwnCruD4tj0cxpTMjffZA
X-Gm-Gg: AZFdTZcpyE1srjKM+UDEYH8y/kU0zmQBOtRmGuGoxCfpVZIg2zK8xN1JwKl6RWQQ2xb
	SUvQl/6NfFGImoRqkZQJnkpIyhsvPTtqV2cJcCCFq0dzAkilhz94yfK0hw0lKAng4tFb1D1D0c2
	UFujjMWCD+PmSZPMvlnepfFDN4sFd8NvjXzt8te4/+aitL++/TZKUYaxOfihtwbwmw10ItFIK9m
	ro4dal2nX4ku2jKi/tLNxwvw4RBvFxNg7KsXSbURTEf3C2zTm1sU8v1wV02gFC/faVBnoVbQ9xH
	VvL6C1vxZuCvZcHJzGct1tlFeO2an2apCnELMek+T2Csp27zzjHoIbwvROLwhHXqocjU60TA+1i
	CSGu83DFwz+bzo5OYN11qfxbYLWkMdII2xsCFKwV8V6typ8BMo7e8ZaMLvykcNoTTIuIDOYWBvc
	IkOjOItKDXmT7Etg0hwBILbPZ987VrKDj/vLO5nR+w56LxdJLwk6yfMPF6zUQo/kQHsl3KQq+l8
	ellv2Ju9CSGMJ8D/0wl+FZqNVS0NgpIntuwGdLMzorllI8FN27D8mwRO1XlwdN10L2KuaVFulsX
	4F9OAp1nAdtpzHiuzYWj535zwZa80I6a3KPlDglejCSuSugr9HPbW3fH14pA3+aZQbuc7sjO2H4
	0okKMJzERmr1w88tZ9+pq2NhsfTnyRbfwpHcXsXJGfkWusSOjsRXZaZzg+dj6+FxEhyRjxBHqYA
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0

