Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=y6HiPmGTLxe6k7kASbBZXbnXt7DNsXHBTfPHpxczkNlCK0HUbixfMBRz2AOP0LeEQH3n
	 vUjMGkcq4O+BabFobBsnnquH3LDKcqQCY7AraztQvPaGNVuhRz9DuQ5+jTB2GEyE5wjIL
	 YKaP8K7gUa5NAKpdeXa+IkiTCkU0Ifd9nSqstKMa3k+Ro9qVHd1AoCT9E2zESeeQgMeAp
	 YI8c+thnAq4glOue6IgiAIHFmueNqHq/oQHOiREIyvJ9IbJvKOJsRKWnczw/7toKP9qVa
	 H4MF/4ldUB6LJuZ1NO42N+uxkAWTXrtDIbITpFsJGH32Td+qaToZITDbkiny18hHjxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
	b=QqJPpiv6bCtJAuqOjqiY9JaNIBLocp1GCaU78t0CRJRef10sjkS6dZMPMDl7yqzDSneV
	 Jr08YYQJHXwBjq8nP7ptUxFgIL+5jDJRGjPpY9FvhoyFpxWv0NAfVBApMRzQcadEvLVZc
	 K4V7+WZjOQsXR2U5SQ4R64Zglc8jxix922HUH04lGCMIa5T1KOlmbedXDMNG2xpTQ5zqY
	 aU+tUlnpDC+qwNyVpAWvF2v9kj/NLJGMthyCjoII5FPgfbjauNFHYq3qkU0Ruan1naV30
	 N7otoFHp3OF86lO9Nu3gwBTQt7QZQkZVoXKVzFV01bpT+hQnzbKp536OtFwwwly12rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD20606A6B3
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD20606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-71e107c5b58so294869eaf.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955793; cv=none;
        d=google.com; s=arc-20260327;
        b=LJ9/BXUx8aa9/4A49Y5t9uYeyiW3H6vnFnOqDRJ357VQM1iqAZGpdZdpB8ZXfIAcYr
         BMbdyhBKeMtVU8uixDNeVfrDNcbKoFc3GwujVS5IK9nUe/b4vxOpQvQUyEEQAit6AQCw
         B91gOuVmcASgOxLpNI4CNBCJOTbLRjnE+WlwZwrBn6A7FDw2IfOgJE0SW92R1ik2Etnm
         EISk6XMBUC2PP6/cDhbymK4M12l5AJXTTYsiKhpy7tY+xhb9KQr5sfD3fdmgh6fnM2Vr
         nVST8ytyMAX7U0SFAcBn1I4atTC/Ke9kV+58rSlem8YrZ8TPTuqA6AosJP3i9+I0TsIa
         2MHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        fh=A3djMtqCF7HzqXM+Cu+NFc8swyteu1Km/d77Edu2wMY=;
        b=IdiFMdBeahJRiRAdg1vUrA7uKDfT3RxmIaiEap0Vs1DiXkfEHyDkM6niRybCXin6OX
         UYZMK7XUoEW8Jh1p5MvtCJYRNo72i5kjHaew3jFtCmf0bu0U4HVf098hJJVu0alEPfhQ
         YMb8QWzun20tepzRqKDVBQhfWLY++5oNEoJbo0gsMBajjblk0qJPbYuCPiRij1YaUrxk
         8t0EKGgq75caPFsiwjQxjfVFy/o5FZJ2PRRsCM+JPld15kTKZQm4cz9kKsubahYL/X/k
         jzBib5j5bYZsLtUINWihSasyNeoHXVnGV4j7mgO34YyLFNm+HfMjCWV3ZwOAFxCIZJa3
         /OMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955793; x=1798560593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=jL1favyxueF4/FNVvK419Uy5Po/nHzg96ipN9Q3sB7YEH4Oscaw8kO3LXd1metwVGW
         LC5DXBA/gGLjYIM7/OiHcoHf9zWG76YbfDR2Mz4KAgZsVsG3s00Al2EA3vXn3OV0H1mH
         i/WEfrLLD7vHyVqKEl42jNP7+d7gXwrtjBJ8t5WHDMCfZtTDKuwLEVOBVX7GqXgMMc/+
         wTk9q+sosDZ8Lyu4fvzc8F3akGnIQiR26uVDb2H1VsTFXYkcScNCpRfmPFOsb1o03bHa
         WOhP7AghWjfFSiQjjje2e6EtpyI5U5xZRZkF5rCqysoQIGmV0Wz5x8AuG3aVTLWE7nn+
         0Uvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955793; x=1798560593;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=0jo5RSeJyHDlhY9YP38CBjD79lqBSXV9EVB/g3iEsI2/xSER2oK8Ohh/jPxe+ubcDB
         NgfcZTAGFrUHBQooos61RDyr9eW/rfBbT//64gGfvLnNEQ3qrktsg2mbAEqsFaT4TVsI
         2YCwG4An6X0gpm04cTUgiDiNmKooFvrSMvw0vvWVjRU7db168jHvDwn3ewiCVhjCFMJ1
         RF7Zn5ixERyWyM0uZJj/rdfa0MLTmHXzR8Bbu6blXvH9hgsw1ZH66fnJWcpI0BJXiIxg
         KasA72NZmIT/sQVQa3Z+r8DFIfvBbDAUJJ4NYzH320+W0H0hJWMjVODMyX5xD70WY3mw
         9VtA==
X-Forwarded-Encrypted: i=1; AL+hErHRUSMKy2GpgHNiIxmiDpV/y1+YJCHfOC7oQpixUNMMsqG3bqfggDaik1EHqKTovxsg5zLAG1E/KDQJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHhvBWzyf+CnbJjDzvgMRUicog2lMNI8yY8rBNs9wbcifwVoasM
	RKmvBVRyix+IjarHpmBzYBoykTGtRSJVegGeHtyE1RbKCSFvPZIL1hoULNlYlsV9HPwQuvUPudS
	SwgzmLVgUuFd+3r60Cz7+xaO3pOwd8V0U9DPftkU0osgW
X-Gm-Gg: AZFdTZeFfLglHUcW/em1PzbNIRnwagxIENtz+m/bi2VXSn+L+5zSAH0NwdZqdZ6q6EW
	89f5qruJuRjU3gaoqluRqOFW+Ned1d02LLFqRe339LCCL5DcUraiHYCcZzpFaJN9dUCOtdY6uXE
	HEwUXhN0oaS7q6enVgIQNyDOmB90MeFRx+59kplJ3Ab7Cs9FV6mt7XVNqfBayLYLeJUAq+v4P4B
	Q2UU/azgyHoLudomWtjpghL65L91X18O5un04XMJNYol396xjQ2g5A3IM/KZNttc7bqMGs2699I
	pM59cmUhMQ/MvxDViDurYBG1ov+CIW3rAK4TYfEEMioE+xnxw3Jaglo+cTBX+0UQ/Zk2646o3Qs
	1RW7BG7Fzdmc/R87Afn0bdtiYoSW0F0JRxsaSk8O3WlLdfOLQBnyXmcQM
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr1931273eaf.54.1797955792878; Tue, 22 Dec 2026
 08:09:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:52 -0800
In-Reply-To: <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com> <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:52 -0800
X-Gm-Features: Aa3M54qBwcvRw-u3JbJOP0GwFgHxWGTCT1PjTcoGZUg2TJDeHW7ouH4S356eOp4
Message-ID: <CANiBRxddOW7=VQ36Cbmonp5fzyBgCEPhf1VUNRufnHtKN8TXQg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
To: krzk@kernel.org
Cc: cw00.choi@samsung.com, sre@kernel.org, lee@kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> There are no resources here, so can't it be folded into the parent node?

Yes. The charger uses the PMIC regmap and has no separate firmware
resources. I removed the child binding and example in v3. The driver
uses the parent's firmware node.

In my held local v4 draft I dropped the dangling of_compatible
strings from both the charger and fuelgauge MFD cells (neither exists
in any in-tree DT or binding), so mfd_add_device() stops warning and
matches by platform name. I also fixed the MFD/MUIC teardown
lifetimes and aligned TO_MODE/HT_MODE status reporting with
max77693_charger.c. I'm holding v4 until discussion settles.

> For the record, the original work from 2015 was apparently never merged.

Thanks for pointing that out. I shouldn't have treated that proposal
as an existing binding.

Best regards,
Jiang Tianyou
