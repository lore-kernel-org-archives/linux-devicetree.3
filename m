Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561233;
	b=XjSOeZIkPUJfRuU2ybfeNsB54YZwU3LUS5+0G/06xyk0Gss2/RjZ0coIi5KEoSovdGDz
	 UybUexvHjgGXV/p54vU5nmdYvKdWZsO/QcDG7JGTegfQU1BYNlWWbG6y8eHTVMWaV/qyR
	 ZB3D5Dpw0kl9VBfjUV2KsATPNMGjrPi9ZP76aQsBC8L6rrak7Jlp/twmDVn50mjRpWccv
	 L+HghRFTANTMoAiWIxtZPuxxlz2bV/Seqlq8Fk33ldRcReV8OkkL0GngevsESFL5vb5e8
	 +dVJkkZIa8snst+8iPbHoUyAPY9lABl9MBgqWaL7xNjXUufydYUgNsPbYOtjupr9b/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=KSdT6JoElEp4vQg6wdLe+sTrxnj+4/bF9XWQjI5Q26QyYqchnw3G+kMzRiBmjI02CK4U
	 AZqSRTpYPNZQgotogPFNNO8ae+jrgZcVklKinyNIwnhW/M2O4UMtPLybtrfCXdcKReIhL
	 /rME4FkhBxQK7MMFB6EWgmTtIevZyO9rZvaYh+uNtGV/TeDHTT0LNkjCaBRYAf8MMQREA
	 Zrar1exR1q8koEVsLj5zuPVgidV/eGS+eIIHp5O7BThiPMK9pcgYSpHpK3wrT5gTFAr2X
	 sY1MnXVgalLTg0HyFJS6BBlU74coB0VHgcWuPiJivfb8ji6SR2XUt2H6FAu2vE74/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F43606A6A8
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F43606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5068182f8f.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=ayAYh1go1p7Tki30NWlFUgZwRjA/mL335aIHpYpXCX5Z2ScsGqnrDdzryzpJl5m93k
         5g88RTmM3cdMjxDMcvUieq2jcGk81fVpsl5srLxzmMdw/X3+ByQj63F2WOD/NrInAEmu
         HFknIOfZYamZ4kn6b8Vge+S2Yiy3F46qkH9P8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=ZXw4jPEZaAVObSHEQbpC67G0Vn1EFfMyEShFqYNPdPf2wdFnVYb+OK7+jouyTtKUgu
         /EBJMdrfaUl9a7u74tRavk3jWhjSw8I5XRJCZhLedsIqz9kC+onhbMb5nvtXmPOwFqH3
         Inbz4IYOvRXsqDUx7Kd+7XJ+Vyd8OLDpsLDXCBQccXc3RKh1haboqulKSWPv91kqRl/g
         eyekeNBPbdf8JwZphQqrhX7GU8TiT2D64qwfKGJTqA+55Z2/zDK5iXH8ATCJCKMRxGwn
         ofycAVqnjXhv8DmjYEjAof/pYkYoF7ssqOYr/5+Wcb9cZPFfLg1xociBqKFUppQWm0w3
         clLQ==
X-Forwarded-Encrypted: i=1; AL+hErHRsSjhrcnvCppQ+ssdJwVEfWaafpcHTPBWEOaLAswDaotyBG3RgMuzv0/1mOQpilUT/d98S9z3zEHH@vger.kernel.org
X-Gm-Message-State: AB4q+uEc4d8Gl4Y6Mreo07wruiVVLfLziMRHbJKIo4LKuynNzHnnmX+Y
	y7O/6b43Mwc4rM9MBPYwN9FxnrNOeItZ6OcbPljqW5vWVb6sMJfyBsW1u0J5Src6198=
X-Gm-Gg: AZFdTZeOjka6RxBtMxfU3gYEEfQVMHsIdcRfqkVzTakl+jIdgEpq90NZ0xH3iZ76592
	hn2+Fd+QAhGq26B5I0tG30pklEg23EiFhmvN+IbFL3xDVZYnG9PDqJDaaFFsItyTqVsZJVwa04v
	Qpd06XMerMrqSmXWPWttT75Fezr2WXthyupiZv4iFkAi9e3ks82KmarKfFUUncVrPiXoXxB9H54
	lforhqLDzrPXYExRQKLzEcFx9BAYQ58REHOqufejvO0ngZFhsUjbOfEvcjOjLsAufPFyRP3Zfh4
	oz3ZVZbHK3nU/I4+RwZtgi4fmIs+di/Env2T02AQKRDLpaFO7WUYwsn1GOQjHZjcFlRxjNQ24B3
	c+Q1Fj8dUqcXYKHbELvJicBT9ursZzcSrzebX9TDcCjS7o0yizJjLXosWM832sbnlkCQI/CNkcu
	V/EWuGrrGy5ZPl0d4LPhF+5j65hryEpZpN6F2GcvDAtqem0tFd4iUejT/McSgTJBU1dI2pK4XW/
	e9o/y7RJ+ogUiMRK6L4aAXJ0sm1o9PNxlu5v+2gO4yDT1cAn9vnACoidRVrwmC56HFq+PQ13xIQ
	Ythz7KRyBXP9oD93Nh8E76QlcdiVisNT6bzTHhp646OSIcD6jcEMEiKx1TNHXwwKpyeBS3lpQcI
	s9I/pexbuTbmS6Idm4NmxbjLcfZfwPMBI12k/rW6eSF/5IUzgIV9Ah9bUtKTaAUTXGsit1GckcZ
	//Jq3OyDC2PpvbdZh5N+3lqhoZZzcRBKe9g+84pHF6Epn+CD/o3Afk9+7RqdicVttrj7vg8YrNM
	xjrX+YXgDx39w==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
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
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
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

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.98.0

