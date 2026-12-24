Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101751;
	b=fczE/CU8dFkDlNbmTOwNpLkSGMhH9yOXlOlr4NUCKXKnRth7P2LPJfNQ9z7z3ZrTU+j7
	 coOwqVskWeNj2Vo9nEjWFyPWVbm9sdAI4VHIOkYX+HGYm5uvxlGwv912S2X8aeIAH6GrZ
	 17wUEp6D+L4+cMIRStwXJsHOfUuKWYY0mGpIuiowQzaeQR6lYbDHqqOX06uj+Jiro1jMm
	 Yswcr+i+cQGqul4O2I0oFgVlP3LNUHqLdkQ2yHnhGYZll0A291eYbKkcUgQMu2xZ++cuo
	 DhASLpSLYijDq9ftdAN0QmKBE6+xuoWG5h5llWaznStnhw2ZIqWYyY/8Xw2YgeS+4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
	b=SxtqDeJqN0KYKSKVwGUs03OoD5fPLpmR5U7xRHW27Wffnqsi3fYBxCT0ZgUj8f/wG1oz
	 gqyCv1Hbgw2r+tqP12Beg9hAZXq9SUyBX8ey1QXNn8Z7ddzkljMmxCa2cbwbYxnRE+GkT
	 yLvJ3fi+aSwhFdKVzxamK2C+Egzo/iSE0xUvJ5MaMy555USAR+czHlzFzEo+Odh13Tm/Y
	 m/Ckp8x72JCNvcBDmJNzrTdnHP6pQ3sqjt+3s/ujWI5OFiy/jfC1Gq2EnxU8iQKKgX2F6
	 iGoe10cYSAPSFew0MN78SvBlTy8Kf5wr/Hwm5wh8B/QbgMFTCbXN4wDsNNzpRcKIKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD43606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD43606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2131674f8f.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101749; x=1798706549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=jv+UFYTzq40ZoLgTPLszJSVTwZPuCswq46tSMqvd180xixi7J5cFdOLYAmZsMYZKaJ
         /EFIVa2fCQkh2pZx3KfiSyeLJry73TlFy0cSz8KeCnCk3UvKF+/OWGGszLaaFbgihXyd
         Sm4/JFB87Ix1h8qz0sCmgPVZaWnf2QCMP4709Hzw+Oq00CRRACzVnllvBpnqt81lkhCG
         5j5GFbrc8q5v6lDP3B3SekDqKPb5kVq8GCxun2Lr1gyFX1Y9CSUghOaZ6W0eFLhqGcz7
         H1JZ+Ie8h1pkqz8KzNOwYWdBRHlFbOQgN9mVovyPN1Jb6QVVvwUXJIVmVGXwuiCxY03Q
         mbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101749; x=1798706549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=wZv8sjUpOIOJjYc7Dn9CSg+sduKuZ8ymsCTH6EuWNdR8LIZZT4gOEDAy//NhZkWddM
         vPkTCyrcGESB4hu5K+hckIdA+F41NTh9jLrEriVCWYZJ7ZffsL+/AOGhXh3VdxHcB+4C
         bNKAzSPka6uf2Zig2qoe/R0751cTNmA5QrgEsKaJDRSibci1zz2LcRcltLqmWfjRbjuY
         HD37uVNJatrgYImmsINbPoS7mPgbT+jwy28KLGcXtFzO4DUnaMNeUq7ZsvXpyuhIcDck
         brDGHk/CPuA0lw4Fn401OtrUYhZ/s73/zepN+cm/ImP58E/vL/vsIrDVrr93q3YfMDM4
         2/Pg==
X-Forwarded-Encrypted: i=1; AL+hErEclHhUrW0Eg17Tn/wpw+8MvE2FZMSXI8jBumvjUH0sgsoMBRyerogxWObe31upitOqB96HToWfX31/@vger.kernel.org
X-Gm-Message-State: AB4q+uFwcQ2/tXvIBIXpIPX7BJ+IcrFzA2UlvSVFNcWbN8eDo+WP8EQT
	DqL/FR3ufs8jVOmnd2bMFSECv9EoYE4ygW6gsZR6Ya0Xkhw1r7Mw4ujk
X-Gm-Gg: AZFdTZcNC441j0QFVG1HK1DIOd+YJuxoKpzBQEam0a7j8/Rfn0oU/tlUKfP0SlLwxPB
	b7GA8MjxCtAxuCGq9L71lowahJras8QLjB2Tw84r/k6umLz4T5hQySvlvfF/uxXVF6CZRKxw+0x
	OYgY085ad3eO3U7AKaoME9cfFXuT7NQsw2YtiqiRmd38DnoauCoPqNBnZn8HtRbeLcfRZGqADoP
	m73tshGsaiyBrAAgFTaLW2JnCSvTrWMQ0L+YNwEAugs+h9bNCSZfM2AzKu4WqntQB5zXDa9uiPL
	MOuatrp6oUnc3E8XtLKhoEo3g0fDDRRD6LJy8mC41Qh0SSSuf6HbD3IpEfbM341VmSljABe6x2z
	H8dPCUtILBzOPjDBtQMTnvjYbr1RoDvwK3E+i+uPn9EvlT8XEI/5J5XketM/oAKn1YUeC1GerNf
	z+Lbh33nf7icVoxvzls4Yz8i7glQTf5sbe5/YqJvp91XNQK9xrHi5S9hMpTb8s3ibnDLl+DyRtv
	/TTtppu7xRpMEibmfKZKYviRzfBmkDe6/N0YOy4Wqvw88WbNK2dH/Iq9JGfF75AVb2Wg2C/flQF
	6Xe+DWp7l6tOYZ9VvX9VWdOOq4mU06IrWHCfgCidjg33ahqS+l/3OWRQuzO7bUuFGyWsYvgZncU
	u0cj/Wn5kds6W0RTkFnI=
X-Received: by 2002:a05:6000:4559:b0:4f1:4919:da4b with SMTP id ffacd0b85a97d-4f14919dc86mr4861003f8f.16.1798101749039;
        Thu, 24 Dec 2026 00:42:29 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm34457592f8f.30.2026.12.24.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:42:28 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock controller
Date: Thu, 24 Dec 2026 09:41:28 +0100
Message-ID: <20261224084128.205-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
References: <20261107173621.3538964-5-vz@kernel.org>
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

On Sat, Nov 07, 2026 at 07:36:21PM +0200, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.

Tested on a Xiaomi Mi 11i on top of next-20261215, capturing from an
IMX355 sensor through CCI, CSIPHY and CAMSS.

Tested-by: Arthur Woimbée <arthur.woimbee@gmail.com> # Xiaomi Mi 11i
