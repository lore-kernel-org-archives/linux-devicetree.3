Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251568;
	b=YQiY1fUKorJdfm2eNcgHnWcFvA5nmO6tCUn4g30yePZLR+QSGPowv6ItdLItITBb7KSF
	 Rs4WbqcVxN6QNW6EccDN6U9OP8PriXGVeJQX/pNgTUpCrkBVgDvTImMCselX4SW8Qk86o
	 x257wwlX/sJb1PAwyk1VHjBE9HEYsZ9ZFDvu3k5fy9/emEn9rt31PvXwy9qchiwMOCkFl
	 k+QUHDknL7OBg1HXgYeKeirBhbt26MlUVJyq+7dSn7hWJSH1XCkEaVVnIDBjuo7gs7Dje
	 ShYoSx4UbbJOzRlayyVA9sj5MRuhpyuAeKhKsr3gQ8IXrEBZMyxAQapkw9glKpY9ByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
	b=H8/0/gnyJ0if2REigJUSSKB6ckOw7vs3WrxVv2c2TFZMmZ8/fJtDWiCxybLxfq9zodZS
	 gxukRSf7DM0FaGPiKfN/mT38/uud0kVoGPfqOaXI+MFl19M3/itoijAwhr5O2nEibqw8C
	 pdekOMdsLyBqV9viIFeqwqbD8kXfxUeMSqO9CAbcr41wS+4sz1zo0MIozSvXh/Hnq53hx
	 HShQk7hJJQWuVLrV8SRsVrCzBy662ap6PNKLgKZUlLtuNOjU8qg6+uM28BIW3me0hpgl7
	 3YMOEwqNQjecX/QXNU9F9VvAewXza92Sse3DoKdU+B7XbF5u1c6YcgXPiyIfytMxjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5D0R2NS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F6D606A68E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F6D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5D0R2NS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8551938eec.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251566; x=1797856366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=G5D0R2NS6ZTQscqgH1x7nHKYFHfVpiPXvYD0aH4SpupEbPscQKCWf1rwZm7LIfb1Ty
         +sIe7Ezso/oJY/+r0mD9AiDkLTBX1JlbN1CvSCePuIQzCA/fBk3VwxWoZIL9Z1SMUNPN
         ai6FuQfy43KkRyHuqrb+vZx+DR70FXX2It3QN3mc7tkfh2QIjgsMikcLzHudx8Ej9N/O
         7fXaDyvTrbEC4dqF47uRKPt6ap+k3a9P06OQz9uAOkA2raAC/G0HJcEOhJ4ghSanSAfx
         JzHaezf/4nX9tplwECRo5ufdS4YZxHps77pIb36METzEDH6qPN9p+q0kfqt5VzLabhbS
         FFXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251566; x=1797856366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=b2u3qCwqwiSZhDKGR8VS2y0ZCBcY8gj8+a2YQnPH2t108g24CCC8YBw3XIQPibEEtx
         eXwNDgiheBfErXhY8NGfPZvlpI47nJ/mUuqduqa/5vUiox5YBOYCwK7cCXk/beY1IL87
         dTIJeT4Rkg0WIgF2gnexhDzKaIgY/y3+CbS35fXFCol6z6u88gWXa1YQ3iCYY0BIB9yK
         2PuXjD4Cy7hrzublEv8gatCoFrkfXfQ0kCtVZLC45aY6x9iVNtUkEyMqIRkEsrakV7ku
         SZKhx3m28KxFBJnwx7Yp++dp48y12UjKDozfHeucvlrEhMgZgnL5ifrdNJeX8zQtQEtf
         PR4g==
X-Forwarded-Encrypted: i=1; AL+hErHRrv2iByjwM976h+OPAomJFthMzF88m5jfNbMbf/Zh4Ckyrpe3bBlU/3R/9jlIutRO4egAauMoHUXu@vger.kernel.org
X-Gm-Message-State: AB4q+uGGEHoFywVyYObAn4Wn0z1hEiRKcmoqu9HOGrCehJI5ypizd3lV
	u/CdCr8xNuoYJmy1pRfLwrsNjPEUQOGZRe4q9b6vmnGjlxu2eAJGJeRZ
X-Gm-Gg: AZFdTZeD8uFhI0a/JAJAcNwAOqH3yvxhaTUS5NdRLL0tixmDtEd7ocfXVSGiEtkQ484
	Fg/p2I5mZIaWZ+j0kKJdMKCLHXjx3Fu4MBMuvEi6G0Eyzpmwalng7s1szAn7DeF7KxeImFR9oUg
	0J0x3jS4l7IXy34UYcpkgcvJax94DlFlmirFDzhx6vxyudLKl0VTf8pWk6BEbeEmWVN4btVhF7x
	pal5jVEa6k82Rfwq+SEONrd8nWCsjr8wLnDFzienaosRU4OxZHv1TlLQRydKvZW249P7AQoWoqB
	0efhCAvmHaGF9oq8cCC5BdoiVfwH1DoYQBTxISco+jgoqxwNZ37IVqF3xIj+Z18RgC4/m4Fahz3
	M0vuWoGwbw6nEINATsFLDWqEild3IKCB6n+lpHqVlzmyAn/DEfUbv9kTxVV1gR9bVBUOqOg7iFm
	sptv5T3ymOjQdomee+uhACQOzc9jMqPunPWYVCEMVqct0iRE7b43wAaHe0vxHq2DH//Ocbijj96
	2H1exnkgaW87if3wC6DtgcYSfPQUqEFOn9OaCWZexKRkr/Pf/IB8Ka7ugGcIjiRc6+c7Yzn/x6A
	+iu9it34p2Fa7hL9kw61gme/IUsWU77CKaRT1dcACoRkN33MEWP697CrAoBpss91nLnm0XQFA3U
	=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr7844822eec.13.1797251566201;
        Mon, 14 Dec 2026 04:32:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/11] accel/rocket: add devfreq support
Date: Mon, 14 Dec 2026 12:32:28 +0000
Message-ID: <20261214123230.1896182-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-10-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-10-royalnet026@gmail.com>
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (two hunks of this one moved by hand, see my reply to the
cover): userspace OPPs 200 to 800 MHz, MobileNetV1 13.46 -> 6.79 ms,
the CRU selector on the PVTPLL above 200 MHz, the same output at every
OPP; simple_ondemand up and down with three processes, no reset. With
one process it stayed at 200 MHz (the default 50/10 thresholds; on
your Q2 in the cover reply). I know v3 will change this patch
(Sidong's point on the init error); your call whether the tag carries.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
