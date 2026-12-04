Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407173;
	b=U08eIAWlbKzN2OMB1X4uwd8eo9V0WWDHG47wh3Fftibt+fAWaMwGrorCGlwGqeJ6Le+F
	 LSjJ5zHlgu4BjTHQM+xbmavJ73uBsldw8/HOwGEhuWReS1iDo33sVA8pBuh1w0c5FWhX2
	 TZ7R2urqCMb7YSqm/3S1dJBwgxCWFTY/7W7FH7R20lhEaYKitHMPKIzr3iQH7PfEN4XYw
	 boc5nzQvtVEvHZ7PjKRiOHiokUycxxvWqj69AOxVyMkzVQmF2mWXkpEbNtkoxkDdjZNDi
	 P+TrZoPT41GaSbSFpqOKKM9rK9vSW/evAn6p+ynL08jn45M5cQO4vmv5ZbuASXjyEUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
	b=0iC5Fr/llCFM9+mz5ZhRcEuzCB16dxsfRm0JS57EtlEkW9vOm1EqfHkImbQL2UgVrkqf
	 Cb79zlKel6+78yxv2iUsA2MdhkxYpK13BRYW76KifqcXGu2Q3Pe+2jEDn2nTmiYBlTclW
	 mpccfp94/sskXhXPJxOqXyunNh+lQNIeCSX/gvqbU6nEJKZDEN8Nn0oLX2lV0sYPAApyg
	 o/tb3dPqR3kHM07rD2gbgiolLy/5tQq1SwMnMkeDwQ5FdiPHPaTpPIqnenjtcpT3nIPH0
	 5HIcSV3TJb12oS1a4dJG+6NPQ4HMXSFgregR+Snm8xaKGdwaa413ubaMojZR9Om3BrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGsN3sxQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA0F606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGsN3sxQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so1677951eec.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407172; x=1797011972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
        b=EGsN3sxQkqvLoon7KWPcOfLT9I3CuosgGKkXgSHr1f5/4sdSbt0hHLMvNQ5YgunO5U
         MRzdUpmOQQg0BXEFvpsBNUU1ioIiL8lno+9E19GoKyNMpAjFZJgyfrHGCT69krRT9yLn
         DnJCEqmxY0oH5qMzU+/gdOlBMFwxkwnN5Trmx6X0nAA561vtXXgVgvVD+TIMCv95vjwR
         +ro8JvywctBNE1Rjo2MLKNkFW9ZA0BJVcgpvdPwyWpz1QhumGgNH0MuBgBWsNgJWoORL
         T3c6dvPOjIqSg+SQ79X2srETSZ5+x1+rnTXQhcBLWpKuIWlZ2kPNlSixEZ2BISbSs07C
         gM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407172; x=1797011972;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pt6PzEozTfZhvAdhoUo2Ffcmm6Oubyq2YehLgrjjvf8=;
        b=u9K0S5WU8CT9i8IB168fZUd0HJAACdBO8MNNj/pfupLRnJtMztoyXAq+agki39R9FT
         fcskEyQhn0FBP3dqde9s85hWCBOamX1Y1J8YA5H/VZId2nnc4MIvN9CEkdhbOXb5Jjy3
         wnUL3+/0cEkCRpO+9X5bHKFaSiBrq0Vhdqub5gcX1Aoc4Ij7pK53SJm9zshYwX3SlHSp
         mLXILlKkLJobr6WbNIb2eynU7i+mBmc8K3J+81vl+hu4vsiKVL8a2D1adhlprHObTi3W
         p6/VVLeg0DJVdizHvmxm2/Mb4TUVBsMZ6XRzec84V3h6+/yQWPEjryHdsVB8MVqEKWDH
         OdqQ==
X-Forwarded-Encrypted: i=1; AL+hErFINLbv78VoE6Xpd9xfF3cMPqV4gkSiANTVOjCa4JrN7Lj3+9kOcBDBt8W493hUbPt4Yl82qN8gDBeN@vger.kernel.org
X-Gm-Message-State: AB4q+uE4qTDJS09eCX0bEOakVH421buG312PKO2iELR9Nm7WuNmOr4gn
	hvQsO6w2RtUQAyvrDbJxAIqG1CHr00e0qGv07KSd4MSCEJnPbGmIw2VU
X-Gm-Gg: AZFdTZeWSaQyDzFANJ62ymvB87RhXHMYiJBHFAxPkjHGsvXpS1kOqRBov+p4Euw86en
	Wm1CZ4UOlJ+Ar4acKHUxyVF/DyxeWe+JHVUuTZ5bFd47EqySPY0Fuf++gRZjBaTLTdXqkPjnWBW
	xF/XiNkFxDqKmIsGuJmM7mEYndaaLRR1IHv3UYvImMdy5hiemI+oPX2N//zp0KEU7lc1MWj7Qcn
	VPcMGcJdSfBqVZppiaSByZnCHUDTVW4npZba9C71k/EwXdl/bpKh9FtBOXDPnZuu7tqJLWlZA+r
	7F2+FEwQ7jCWzDSNtXqQIlO+Fvm+1LtV4kb9viKXOL9tub/etCDoiPpyoxtLPZjwm0N9AB9CHlT
	ibe6vLUjupKk4JZgWb5sc0k/R15jQWnpzS/BAkhMJ0X8eFn+IgdhHXPYOaRVT/r4/mW4yC+syre
	/jkssIq2+o7L5on01PpxNyOHuKE042rnY1nWSR7xMJNwZBQ5v+YJsKLLaVWqzg5JTDsi7uMjOpN
	Pqq7c2oO2nnPCsyv36MpXDFvrEwfVgIgvO25xdCknuGKVuzaBqICBbmdu8br2HfSjLT/EgEL7yV
	aTyLerggAPZqWlTQnBs0w5mEXN0TMoQfsKJm6NWcoCHAvV1ER50hF4W45eqEr81+IhuNZN0vb4Y
	K4kJ9d/jv6mbF3nO+oZTY
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr2677889eec.25.1796407171635;
        Fri, 04 Dec 2026 09:59:31 -0800 (PST)
Received: from default-vnic.degu-barley.ts.net ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm13560408eec.10.2026.12.04.09.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:59:31 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	chernyav.a@gmail.com
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
Date: Sat,  5 Dec 2026 00:59:26 +0700
Message-ID: <20261204175926.1269080-1-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <20261201110235.3327189-2-huynhtuankiet33@gmail.com> <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Hikmah,

Thank you for testing v4 on the Xiaomi Mi A1 (tissot) and sharing the
capture log and sample image!

We are still staying stepped aside so your series leads as the upstream
base. Since Rob Herring gave Reviewed-by on our samsung,s5k5e8.yaml
binding, please feel free to reuse that binding (or any of the v4 /
review fixes) in your next revision if helpful.

Regarding the libcamera warnings in your cam log (missing s5k5e8 static
properties, control delays, and sensor helper): we have a libcamera v4
series ready that adds CameraSensorProperties (including test pattern
modes 0..4 with PN9 and hardware-measured delays) and
CameraSensorHelperS5k5e8 (10-bit 0x40 black level, linear gain code/32,
4-line exposure margin), linked to your v5 kernel series.

Best regards,
Tuan Kiet Huynh
