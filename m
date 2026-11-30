Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=JYdVSypXoHksqosSJ68lh6IOiMuyJ4XkHwYQhiywXQaNCL3Ih0/F7sMsef1u0ZX210KA
	 +/llezCGeMDFXD8t0LzVVyeHVJvyua1rH3hPuAcnfsZzqMw9Ke/0tQSQ9n68qvyOz6HY4
	 7Q/ZDR8tobj79AB+MyJB7/pGZs1wOCtOrFncWRWVd4X4w9dHSjmifSSl1OCqww3s/KpNH
	 H0+nrqXLdcMayFaVwwRsxKNLiDaJM5CZaw10Rq/VFVv0NVlgrBh0+ddSawXAdhhSCpbG2
	 2S5euKWHAoWkSy8h1IwtqjFvbUhkzGOg5u1lxYDJ0o8IZBoqnawumwXrFW9PNLVzwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
	b=YN3u09Zr1GyCNpL3hOFCEAbCH3eZH1glXI+yctcJxj63IyEZ0Dd3fBLR+hUSMcsewZv0
	 NOrFb2W6lBpWMT7MS2h4neVC8tl9LrpDLI0s8ZdMhzmKCnSZJmYIn2zIJAZxGdi8BYSDI
	 Z4/lcxU7MMDiQ+okR6eyjGLhV58LG9CZ5sdP0iI93VZBdKc/P8Pzo+MRao0iz1RB8sbJb
	 x0Yd+O6Bgzm64TsAtgBdN+l6wNlt7/+vRikdOyJPqb0Hze0ys3X5UuTczzyA/WztslE+z
	 30LRgCwPIb1kZcykspiO0cVcekjLHt0DjuMgtfjMIdkiCAa9emJSzT6zudG3PRZJkzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507D0606A684
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 17:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507D0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so65531915e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=LaIYadAEL2DK/bDd8Kf/HcCDBCjuR7OB3wt+tRVHbDl+mO/OPeSRWS5tFpoD3emvFi
         TytQGEUZDBv180grtYzyX5djf2QUqKv1cTmeCB51YrG46hRAQcJO0jQUe1971XGKkGbj
         gjBomzJAAFRRYTL0jG9o/Bx83idv0LakoyI72liWQr2T1XxkZzyplxsNVmWRv95gIm1y
         c0+hjKPcD2Gn8eydzOpcw61KTWChoLt3KKqbCIiULBmosu/auR5i10iNeQNPLMH2v1Ry
         V93NywIAVMFFEY3ZNU5VxFp1xLd+pcrnaNkgfgidXC19iyddcASoze4abQqQQ3oMUjW0
         T2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=Z0oN3aufzawIpfGu3dN6SyLzFpUzz1h10FC1huT+6vYx+YxdxidvO8ErDTPdBQYlGf
         zm/7Dsuvxyy+w6T43CLYFXKHgVoNi0rTCMgfVajHuhrTWaq+5rUhcxqEx7Lhku0tFv/d
         cl6GyxLRC6FLQa7psbEXT92rDXXx69+gYu5/glCGnfOuWce9FIXX8E+EoU7hIkKcqRMM
         Ef+fE7vUcIzLU3MOsdxpjJJm7DaKHGeA8H3N2Z5coSwC2M6QzuDXEv9S5SXrrNv1D14u
         73EyLndf4Bid+68U0zzx1muSkvLWirfDbiZwDg3BLfljxP8vDm1yNkAGSRTEiJoXVYcU
         iIVw==
X-Forwarded-Encrypted: i=1; AL+hErEFIRPAoPB/LScvYH68HrcpdAtbTETDUBgRODvNckuvcfMTrlES3lwQ6en5svbRbP+C5jNK7MLZHWVr@vger.kernel.org
X-Gm-Message-State: APuU4Z/YJnt0QBjhfY10nIkXjbHne1norRr+YF3Y5wCOKTdIa7VZ3xEX
	dUZEnwLNDxaLw15vn9xW/PA3TImq4uEvxEGkmh6FYkhkFOoK5sOpuSa8
X-Gm-Gg: AZFdTZeKUOOohh/bZjSJLppYV+ST++GqQbskboRqjcMSeXi+ilU3oY+8t9T3AdANnr/
	cKmhUsCcW+44rlwnfwa1sGrtXZQYhAwsJQAxg2e2McpV0RcWsAjQUA8cuQ3Fn6zkxvL5d8Lj52J
	BCYeahe57Y9Eq2DdD9eqp/N0uMsxV8TShf9JoYFwc3t/3lMywWa9RX5My4+LokZW84KtOpaEdWR
	sOHmGn9BnwAVWBWdFthbBEkcOHspZU9KvHTTx/uoQqU3JSdv5cHilXEGUpw7w/Fw+Xbt9CT6A2S
	3VVV9DcufWYj4ZDTAW5slA1l8bwYHUc8N8RYGpqhCDKwUm63XiUmONS3emy+vP/oXkrscUHO6WI
	3tRx/Fr+Ln55JCW1hbTk4dIzFS3UosiGlWfRpTeepGpB64wK7UQjf/cjgLaI/9mO/aBkWBRYNqF
	KsRIQeqkrddLdb/IkEWJU4z+pThj0L/mBeQzu0XOZfTIyx5339hfbhGwa9IRiyuMB4ZZYb1NTn1
	K28udFnQVGfxNWU8hMdIeMm5TLXCbtOgNw1w7oB79uS5KDzoctCnn+Lm0PZjfxU7TSnJrierBO4
	+fpnyLYP7UlmuTapXJQ9bKRncV98Ja/2ocQxpkTBSRlefd/Xhx21/VHIEKwDPFklvtFv/2SNVdD
	W+QMTPa/ov4EzqxUGhpjyYp9PaQ==
X-Received: by 2002:a05:600c:4e94:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbb79667d8mr227528085e9.6.1796058558574;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] interconnect: qcom: implement support for MSM8998
Date: Mon, 30 Nov 2026 18:08:51 +0100
Message-ID: <20261130170855.3784416-2-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
References: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 8 patches applied on
v7.3 (b4 shazam of this thread), together with Konrad's "Assorted fixes for
icc-rpm" v1, which the driver needs: msm8998.c sets .qos.aux_qos_port and
does not build on v7.3 without patch 4 of that series.

Booted from RAM. The providers probed with no error in dmesg, no oops,
and interconnect_summary lists the NoC provider nodes with
c900000.display-subsystem and a8f8800.usb holding paths: neither MDSS nor
USB deferred on their interconnects.

That is all this shows. Only the display and USB consumers were exercised;
gpu, sdhc, ufs and venus have interconnects in the dts but were not
measured, and no bandwidth or performance was measured.
