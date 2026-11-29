Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945092;
	b=EUkrwjo8i5lgUXlClcqgTZgWVJQaWVrOUro85njV0ya+OrV0BrUaJ+pulYYQCep7bz1x
	 Ca756HnbQgszsj3+KGYDLfDWBAwv7yYVQJjxHUX2vNemp909+RGKq0buN2Vz/wOHqdMZO
	 UCLaywn75aBm9C4TwRReZeZtpqf/SgBD/09J0sMar8ockRjKsI9p3Bs19mlgAZKFFWzEV
	 3nGQRNeUnNT6aOH6khUYzgZthIO3x2JFYsHsfp92swLcb+km8ftbGVXxXWJb7GlmGTKSf
	 PR9ExOsnjo+AfVsDL7EaoAt2IWTVaz8O4JckruRb/y+B45Os7POzYUIAOWN0FRRLMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
	b=XAjaSaoi/qMqH1rPfVgm9Ou5vFnc9emQvBOUOpepB/xQ86MYwLlta8x7F3vlI2q8U3CF
	 taioibhu9jjgcJagjIntV/7ZlBVa9B8eFs0KNi+YFlXFKJu8QJAePslQwR1UhJmYNPR/a
	 LBMWMZtHn1oUtY3r6YX67uAt4fvZOxvXhB/8tdO14e6N9mGGkDPtEU/u9Ao9G+LTCbWN+
	 tK5PphAlU0aW0Z8CCxslzsJHj0XL5a3jCXRambdS3kxKnY81Sg8BlgzCs0zYIWNWfL2qu
	 2Rlwfytk6ZncsMCMurTbab3k2HV1LcR822LAKjy1OJUxCKrZb+ydJEc/YpU9yeayRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061E606A325
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F061E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so5425013f8f.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945090; x=1796549890; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=U44893sVmJ381sImxQelEtIO8Xm+nb2nZXmMjEurDEwpvQjfSkmZqT9NKb+3SIopA+
         B6/5GhWRAYrHUczoKLt+ut+8cdx+CWHP/c3f5nksLm3ABmD+V74FOEPAXOlijvXNg2rL
         Oonhjw2N/BZqUwnIKKAo9YQ+kznyl8eCR9ItKIfp/Jngye6+MAZOFeGvhYx0l2QZZxNM
         ym0YvO13wUE/QEyuykg9B27rsHv4iJ/N/N716qiBZZOPPytJK+qiU2V6QdpgCBtWv5+i
         Cc3CsKiUCzlZCOVO0XWTJoOSjn32uOI5fvaNBxE+KvIckw3re25iYhUszwHCaSZb3GCb
         Ld/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945090; x=1796549890;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=vNikhDVG83sPYy9iQ1LEjQiLIxdF5mLXrE09Ko9fQPP6jCLT4vZDof2Pp8x2Qpq7br
         g+NvCYJSV1qiczw9XaImGdszRtgQfS0o3QBqMpNRpl7ql6lNBBb8bkW93pXnZcTnwQte
         kY0/cTxOXO8Q93dpFoxTnEB5gigOnjTX+AdxbaZfogQc5gNqFbDuPykF68/Hr27SN/oR
         hmsvbxzvpJmLhaS/Je2czKqCZ17ix82wu9SN3iCDbXDdWDEsQQgsQRtxSu0TBFA1xafr
         I5xNFv0iDJlzTQuu3IQVJzJ9QGY36I/8vAuYBX1PueQDtIHDQ3k9BOXbb9tc4s/XUIP9
         kHeQ==
X-Forwarded-Encrypted: i=1; AL+hErGw3DcUtauE6dgDtJma0rhQVaB/F7fwBv3mgpeI3vNq3gvBaK1RQ2ae8Eu25vEkuaCpvRvh3axXLqPi@vger.kernel.org
X-Gm-Message-State: APuU4Z+kMn5oOGwtfq4OSqPy8K/aLAtA+M+c+ha6dO86e61ingmoJ6eo
	wGCk7G+ZdjIYjtFSwN+tt3BNy5TZe4gWfDw2qj/pKh//Yymv3p4xy+0JHrRQ3dw=
X-Gm-Gg: AZFdTZc0RwR60PWhvUOPxB7qWtWD/c5bs27Tgb2ry0opzbde7kCxlMN/saCvxb6tmnp
	7N7Fn9TI5VporKWIsIttv/XY9Z9TOGKuLdUiDINr+X/dh6g8ZMfVHBPL3dJXghMkS7g/fwFk5aN
	H7hET34w4SFw2inkhAWJfetHxkr7XSARy8fau4O3SVWQfpYQheuHCpP7z8WpZhcymkZY+yHOEOs
	b42E27P143THOWucxEWtvHr8mM/oPqSzFn8lYQgmxqmapItndqMVMQ41Zzaol1r1nxhx+C0B8TE
	CA0Pcx3qDCbxn1oB3xyNSXLKhmyjm0X5N83CZwX4zcTnXdob4ZX+n0NIxxQT5Wu9juPzZnEurK8
	Hl+2v8AQ+ErPRNQYn7a0majxDlLCYY0qVawhAiN2I+LB2W3026xOwjeWay+L5O4N6l6UULa4tGb
	9eoaWWrgf5TEwER2g/cAZQnjXWbV+Tx4k05GUeIO+Z1WtImKQLpS6vKQ/agKnCCEfD9kBsXuhwT
	2gihmp5Td8vlCkJBCBxAxCk+EREucbF5cR/3E2G3OPI01iKf/WUJ/X38WSI/5vQhu1qzC7bQ+2y
	JeDoquMZdBRNKobSdLaRucnqzhnC0KQCE+Sf8Te1NERv5erxN7Aly9Ul73v1rDEJViYkPezRC50
	NsSse
X-Received: by 2002:a05:6000:40da:b0:4b7:83a0:6c06 with SMTP id ffacd0b85a97d-4b783a06c89mr35574659f8f.15.1795945090143;
        Sun, 29 Nov 2026 01:38:10 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:09 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Date: Sun, 29 Nov 2026 10:37:57 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5B034F4E-F827-4115-ABC6-2FD7FA405E60@gmail.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Igor,

Tested on a ROCK 5B+. The tree is v7.4-rc4, where the driver and the
binding already are, plus Collabora's rockchip-devel, my board and NPU
patches and two unrelated debug hacks. With this patch unchanged and a
board enable for the 5B family like your 4/4, a 1080p60 source gave
12 s of NV24 video with no missing buffer (720 of 720) and stereo
S16_LE 48 kHz capture with the expected tones and no xrun.

Tested-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com> # ROCK 5B+

I can send the 5B board patch on top of yours once 3/4 is in, or you can
fold it into the series, whichever you prefer.

An LLM agent (Hermes) scripted and ran the capture on my board, and
Claude helped write this mail. I checked the result.

Francesco
