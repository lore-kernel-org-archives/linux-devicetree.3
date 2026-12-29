Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553414;
	b=IUmiwwBMNhNZGkyL4yjPT12MMieCfe1GsIlgPLhncPACWKw80v0yzj58ktysk0Iw3s8k
	 mYEDqh21hTeyDNOEq7evZEH/nToV1Plk4T5UH0FdBdhwWtnGbzVDtUC5ZwxS2j034w8mP
	 ZurLiYu25c0+OwWmBwbBAfuicKDP8lRu5v673fSo429nZYqGLn+zuLdMQb42DYXRCEPVw
	 QZj9TOonLiJjqczDAVPrQGZDaNHeoklfM2LtBAjhNglo1Qk+08iE9TTVQ0/fpStlc5HJ6
	 mJ4TrS3D4SObiAFc6KFewjsldwALqJMTASz3tJd95DTDo0HZZiccZrNPjbX07tgymSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
	b=GtLAw6RuMiReiNO5XxkhxQRuTaLjGXYARZDxZh4gBR09VdqZFdywLqaLWuuo4Dqydi5G
	 LeHfiHGMXTWbSlTfXvkjmFmjfMJYe6kADabvjc1ibZFxzht97vNBGTsCWUpngs4p1a18H
	 yNOrCeQg0OtmFCszE2U2fXYpp3bc88NgtBZysKCVm8//WltjpbTfXs35v++zodmFJSKXo
	 irS2sjHxPD2uVzwM0xBQNnnsONSAqkr5ovggj9nKUvhMp6+3ivTPKdFjWHSjPl7H3G3NN
	 jM1zD5cx63nyotE/IRzqZdWeJ2KhcB/akXMcxiUGRcjfAzf4Q+gIBXq3kk6KZfdR88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pAURpEA/";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8CE606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAURpEA/
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so53245727b3.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=pAURpEA/EHd848rdDsVB1UOSWcVC7/9qyhut5Dee7TZNxTW8EMXfr54OsW4qUsMden
         fPYhJWr2iO9x555xg8mix6i5xAZhOcwrpdXLJiT/sTq2ehCHFUwkpZ0NvLsRLMC2+Dxn
         XyylY8niPEhDpNE84r8Ci44Co9m3UeK0ly9zBkt7MAluKOiBnPH6vWs/QPDXO76a6/f9
         1O+pe9110JfEOLGYwS+Aeuru6VCTI3lkU8cOD7rV1QGhtkjngoVWEhP3RoH8Dj3Rceif
         1zsPqTvXC70eHMWOEsS0c/keU+HfBD8TbSoToWupb4v9ARDhSn5xVyojDR1PtAL4nJSa
         OClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=T4U6K4C+CuEJzcU+yHJ/R/UADV2N1JAT621D3cprwNXUr1cerB2lhW7NRtMsQfchIV
         XwOLgXKVfW72GWjgyAVjttiTNiWMSednLmpETPayLGKk2ovCPzvplt/7Kv8FlAjcLkDa
         SI2D2hHXcQwnbP7eJU1q1D9i2xOkoewkP++EboxawY/0bzskUm7AzGhVDI4ukSDNX3lx
         s/JErhbwOryHM9gFqJemCqQJZJQCj86r08EnHZiZBV8kks/X6nUXOE6A2j+5BPcvzSzb
         BXrcLJK9WL2gts5Rx9odtrlO+0QVZ2syCRERibi+ebKJQDyqt++WUeohXqWQsAiJuvHZ
         IdOQ==
X-Forwarded-Encrypted: i=1; AL+hErGIHK57SwGshJ4Q0jMIfeam5IOLZGmOLsNl2AHbQJ6iNh8O0r7ByzMUPWmG+VjGLBdhyvEpAYSP1T1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uG7QSQlkfvmafKhAOsoiXjmOd4f+ClFc5E9eXssEoAsXByXJAmT
	HxeVHX+hGWDZ7DJLfmrEEP2l7tnGFBnZQq7vYW6ihc+OcyWKlroBfYtH
X-Gm-Gg: AZFdTZd36KjbcTwLCUEFym6Hdx5+b3RVh23kCyICIIeYQid1ULxMBickD7z+jiml3/d
	Cix2LOI6BvhlJoK7APlUci5428uO1eWwPdZQ79fYypmxbFYhvAzyQ0HnmtEefk+I9UVnEMmH+jU
	JHrEbV1QalM5xUHBzsDQVmEZ1dMKTUNZAsYTMnk0FmmfnxOWm88WL7dT7fKtB6jKd7uQ1lrJw09
	KDmfgE9TDLYM6TtbL8hS9wwexIzwRBF7t8IqMBvQEg7pshFouBIN3Mr6vZXZikk2ooNM+dDOOaR
	sWkzwY9yYdAnl3PoJ1DBIaDlhMFUklfnZDcEv4bYIgupwejheVlGmm9tygxd10Ms+4OMZeL1HKA
	zRso5SEK0VMo0pNJwyL4AxIaPQBR2utQIIXDq/0adY35+4EMMU52NDUetXx3N3J9kMhSya45M6A
	EetPgvcCKBYu4fAOLHic0c/D1oeyyKN3+d4+C9LG2WOJ/wK8gh68o1EgasWgjGphoe4t+RZfWB6
	oONd3Oezqo/AJ1mzmCowL1wkw03ZLD0GfQX3XbzKIHajOevXNi6rmm11OslDQnkgV1G64xHXE8P
	K2wwxqtr8eHO5UiZq7NVUtSXZqVlOyUHCmPZxYkrSOid0qo=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong
