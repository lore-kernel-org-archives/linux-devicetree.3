Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632050;
	b=4pNYN97lmCSVGibnBLA4RR0o1Ah/SDbkL75Ijl04G/8Iy87WxXRBXDp/m7NLKP91Z97f
	 aVVj812TMhAVbxkWnjJpPQBQBH/7KhzADu2zGKb0FpXMxrD/CCrYhcBPSi2MmBX1sOE3U
	 wH5eUFLIZGPlUTrSH5/q2Od5DbptK50kUscZUQC9ynOg00V08FMpCQyqmSkG66FuvIcAR
	 CGILsDUqDFhNp8JW/1ggNBlL57AudX+9nCMxAK4B/lHYTBm310g8Djb1UBCOUp0HtYFro
	 M9TKGbFQDoPkGcPPCC1FBh0Qq2i7wVMWgapLL9EAIu5TmxNhYQJJ84hVW0ModJWn2VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
	b=Bpb43nkZ+UBiWtWVeSyEMkhAPmMTcg8CIHA9FJD/12P0ilPDSbDlDjZmtdlb4scMmaA2
	 NAxtE6hOJqRjXOx1I/YNjBdL+ijgi1MHjhnY4675+IwnUsWO4C1+ZPixUrkvnamBjw9m7
	 e/2YFMTaUHxKw+pD5nCIHyWn7RG4rcUZ5NcN6WnPiZthCXgaf6FIs3oUSs7CtRjvcUCiG
	 AXH4Rsi4hqFtxwgZnI5Yb1oXdXCJNjgi/oy1v+/8yUz1C5Ki4Tn/SPb4vsYxRWjtvNa0C
	 XTneCM9J+u2Nmhb7pTXYPD5jN33puTs0AbR/PZW6qlxZ6EO8CJPeyeY/NzONoCjwPqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT7Bmef8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468C3606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468C3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT7Bmef8
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso432008166b.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632048; cv=none;
        d=google.com; s=arc-20260327;
        b=a1Ey5nqHq14cnPzcN6aoSf1i0MsHc0NQ9sQISpzr88LLhUyzJygXEyFWmqtIYC3F2k
         Bje1OLQf7QNkg+P611oI6LXTT0Kbd6TesGJ3et9DmPzkLRECsIMzQrjzuFmjDrhdrhnm
         G/93G7G3lQ4yzsxAqJ5Sd6vmpkjZhoxgoeTZzOcx9LFjZyzj4nlRCbfpAgMMb2wlca3x
         HBS8sNyfFrMti7sh6q3GI1Sq7J6H74fuWExYEoiYet2FjO0XqFYq1QTqtAmx6NhTF9qr
         bnRYTqFzIiqgAd5MCvGcxsmLYCE1CVn/BoVYf1Lqb149CB7+rwYWWgI9KmV4k7Dc2Z7E
         25QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        fh=1MrTf7L7R0msRRR6eaO3hdmMOv9OfzjcUDAEr2VmJck=;
        b=KDtYhBfisW++zMkLzABbA44NBytHkUxkOejF53ejojgkMNfHZG6CB3Y4gVf7H0fpu4
         CLEe/k0NaXw9JmdySI5OczOkFEfs9NUY8FVy02r2vpiYjEh7aMsBqZpES8ZqlexLasuo
         kL871vRL+ivTd7w4KTKlB7Q/Anm6AuRqxTHUWhf90N0nsULe949N2vDr6FkVqzEklKCZ
         kX7rCXpEA52rR5JVznp1VJWJLndsM4AYo2g9GprnD8hKBSY+h5Rhlzh+YF36z1KBIwo+
         x7s6GlavRf3fB+LnmFb4XAHelDFuPPYrsFM0p8tW215J6kRdvxH9FJByh8ARYXAeBj3G
         8seQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632048; x=1798236848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        b=eT7Bmef8f3zZBOGoJcxIu41Sj98NYcDaIQEtJuj1YIaUeWu5CC9djyJ6bFn/GcfX6W
         cf7tmoHmz1ohhbsFQ5SV70OpMJO+5iyBglgiyJ6Zxi8BeiVNzEgMhXVwvmvoT1qDixBj
         QydyhYRFFEX7tTXNhgVyhJzhO5svxT7vWqlZ1rRx7jtRz568tmUodz7hHf4fJAoSIT59
         DQndRxyWMA7mJku2jS166W+8+3lp+sFalcunhAFxsV7+bf+IMSJrPQu8ct3kwhq0eEqw
         IGfUbnTMq2B+LwlXrGgBatMNmQNtIZoCIQw8fgHsUYUE3r7VBmXF6ZNSL/qGftBSQdw7
         u17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632048; x=1798236848;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        b=2lQOSiCVqEldC6/Fm0E9nYtJNXG0pXHM4aZ+3XH6f6A1EMer4rIlrprMcatNaLlNsI
         pM+AOEGdXcd/FFkBszgrcD6EO+erVVUuH0mb57v9u5il1436xuvIPiZlyS3aOVRk0t80
         cxryMJaAcFJMOPD+T9oofZp5HugwhpHR17qBdzvA2L69qjKblD2UWoZwTUqWepyFsTDJ
         gJPf3fMbhN+gDXhjn9ubIR4HWNCCp1AFtyDN21ISmqQA0+JHtCzQanFjXyHSi42HW1Ro
         hZk2y89rOLoHEy9rYf1MELGxvoLuQW+NePML5Cwk1h/4osSlJhMKlARaQvK7R1zoMwC+
         vEkQ==
X-Gm-Message-State: AB4q+uGlWD9mu+o8W6QGLnOgTRnXSDwpziJt/JzeG3mBDS5/rOjYoU6N
	pJTtuTs/0Uo5mFlHiBmchOdar3iq9+raZf8pbwy1CmyrT/QvEttn8Bej81Ngx1yP9YG1SJaMlOt
	LIpy6qCmNNHX5676sfjlOIhsUgYG8lsQ=
X-Gm-Gg: AZFdTZdEq7LvilAyeCeb7mQeS9AtYXnHnXZcxBR7DdOQnrrK4Zt0O73TWFTcoi5fqVx
	tRvRs2fmMzmEVXcns6uEw44bAu1dgau1hnnGQKnB9/xyzJmNXwwaBJNjdyKBhjyEeCa0wZoETLm
	PgwWLKe1SyQyICwOImRb8YAR8Nb9IFB9MZixFvThBkYNz+/tAqddd9PJLb6OMDmPn/RJJfhHx5q
	k1Df5iOeM/fj/hOpsBgkLTDn8C3OXCGEcwryRXaP5EAz4cwigmIYlB/PiHVTuoqsPAsEr+hvwnM
	7OjKh5oDqCFrrK+aKXPdEyT2ataWHWjMTYbvnKyuIge53p9S8YSjtefwQu+Wf/j5QjnvTW2BMYj
	xsYGVhPV6w4vRqX9lHOGZQG2Nd7UpDYo/uhjojurEx2J1D2O24QOOxL1bv6dhy0H4y/SpQFOj2L
	22oc0S6Fggd/GmwFAVri7tEUqW8aLrOK+rpzTyhfo9z0imeVv7xzF8TTlUUH/xsXw32eZx
X-Received: by 2002:a17:907:3e9e:b0:c52:4eb6:3a76 with SMTP id
 a640c23a62f3a-c56a36de6bdmr549395066b.24.1797632048066; Fri, 18 Dec 2026
 14:14:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:14:06 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
Date: Fri, 18 Dec 2026 14:14:06 -0800
X-Gm-Features: Aa3M54rpfcqvrELYaNw9TFuQJp1eyKz_-gKTPLh4I0L23jBJgzjZl9I0vNrm4Yg
Message-ID: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The extractor removes hidden directories from the os.walk() directory
list while iterating over it. When two hidden directories are
adjacent, removing the first skips the second. The extractor can then
report stale compatible strings from the skipped directory.

Filter the list in place so os.walk() prunes all hidden directories.
Explicit file arguments and the existing symlink behavior are
unchanged.

Tested with CPython 3.12.16 and the in-tree leds-gpio.c from
f9a8dc781b30. Two recursive CLI cases failed on stock; all five checks
passed with the patch. The controls cover visible recursion, explicit
file input, and directory symlinks. Python compilation and git apply
--check also passed.

Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow
symlinks when walking tree")

diff --git a/scripts/dtc/dt-extract-compatibles
b/scripts/dtc/dt-extract-compatibles
--- a/scripts/dtc/dt-extract-compatibles
+++ b/scripts/dtc/dt-extract-compatibles
@@ -98,9 +98,7 @@
 def glob_without_symlinks(root, glob):
 	for path, dirs, files in os.walk(root):
 		# Ignore hidden directories
-		for d in dirs:
-			if fnmatch.fnmatch(d, ".*"):
-				dirs.remove(d)
+		dirs[:] = [d for d in dirs if not d.startswith(".")]
 		for f in files:
 			if fnmatch.fnmatch(f, glob):
 				yield os.path.join(path, f)
