Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657940;
	b=jsAit67EmvouJRpz67BFMMIF1QjllaF9tGZRvrBoQ8gfRzCUa+bz9jBR3Zm1bEz/d+7D
	 de/i44Spwaw2KH/tclvR8viIWqvwbvUhSE9UAIuCikyr0ab+YIbljeltiTUI/g0OGRfVy
	 GElxKGrBUzyg156ELxs/x98rCA863OkDIz+13W/JKpirt+1sK3+i9d5MhqvHFIlzeAWj1
	 +cWomSTurmfph9gN6X2a25Pd4HUilAPnbDkclIKK9YIFZ8dOG5wv0cSrkeneOfT00ee3j
	 tkgCvuHraA3lFexhTPFlMMGvumMZa9kz7YtuhXl4CljEnKgoHEwSOQrVHa4ODWYr9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657940;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=;
	b=D7O6K+5/B4TjeeelxqvH16RClsOKlkF1IPT7xTKpJor9E/nEUeaYbaMnaQNI9KwuSHms
	 RF5Lbkr8jhj2lUkzfLox62JAHNFGJNTE9WZwWuvsj8Q0Du1auPpVkdrzamUUUSpTm8ZZW
	 Swhrn4L0szkQAra6vgG1VjqzOBOT7ivou+8HI6Cu3U5Q8l+7mvBUzx8L3nDAM7AIKZ4Vh
	 XxOOqGPG+WQHnAqsNMQNmqI4KalprkQeFyXSLtlhohq0EpKQUGjn6KzDa53ACzcvQJp6D
	 eDYJs5o2znv4cTujtDY+rRepUCvcEkV9MjPFj9FE/SU7HiqmBt2qcjirq4ncfGRRWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=ulr6tlcc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qyp2i7FW;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC359606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 05:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC359606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=ulr6tlcc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qyp2i7FW
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailflow.stl.internal (Postfix) with ESMTP id 1E57A1300645
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 00:25:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Sat, 19 Dec 2026 00:25:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797657938; x=
	1797661538; bh=jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=; b=u
	lr6tlccQn8T1oWFfCFe2eatIuQVRNRGZtarYJEncFMmsMFWqI2goUca/RfLPPj/M
	nJKC1H0tnPvTGSXM5wMIzkx1k0/eVB+UUk9Fl8mZITVwX1o/E2yjXyaKAi7+0hKT
	ZDAPJVxLUsz8eD1NX4wKtWxk4Gd6z/oIu6sYwvVB63z2TDxFYEOrdwoCSrO8R9Wl
	7NB9thpn4RiEmvNA2BoeU/9feLNzbn2KWBEXNUMGm7X2CFW/Ms5hPrmiIqXXMPnH
	gmjOCOn/HD5m6Ogj4ywroZEs59zCcHYskKF8N1B/Nyp67RUMLfMo+6Wjymb8UQhS
	0+YNjBLUFxx2bh4xDFKWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797657938; x=1797661538; bh=j
	DavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=; b=Qyp2i7FWUq+2WHtAh
	lNhP+8sNzxl1aWBxEZeWHLhi1F5BxPPnIFVHiIOy1guTcnRKry/3qy+hT+SOvdTD
	H677sQvh+tnXM3YUISItR56834doQVykPLfI7PoCE/xXq/lqyCS9eUdlgHgpmOok
	ferj5Mp1wYhK5yK3BIVfy7krj7XRidurv3bpO4g9eSTRP82OF/T1opUzTu3H/Z+X
	LUUc2d1ANgCJ7un3tg0501zNRUjVyNPIWPthCyMkPfjuUty/EJVdl4Xm8gBnk1/Z
	l4RmEoIhjGBItmJVy1Ga6oQMsSdd36R7z7eIXSIt1BDqRCeybDgCLj1fsy8OFEPm
	7Eh8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797657938; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:TsuMRy8Ho8tWM3FnwUenmFXXTtUGIYXiIXooRHZZFreRSBx
	usZF3dnBOsGBokdkAOajqlmZVzMSULeYRBQc/cSvGo5IVkhD1v8iU6pLNZzsE/mH
	Fbq4d0BlPitlv8Mrgfwg4eshEW7Y4WWvTtmDjO1ihdB6XWrMifY60VM6uXwp0Dmc
	HVdbGggTiToC4CSV/zAQSDWFtQD/oI2+7r1h38OQqUbx84UrGVM1PR3mqovU/aq3
	Ai3lNeFZXehiyg49bpnoPfpZ1SHQ14bRxRxwpZzhByPmIynoYSbYkWZqLESUTuHs
	WQjgznMUpBCym4vK0YoyNBDvO8D/6iSYQ9Ql0Hg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P9bAiFdXQJ2ZmEL2aAfOuNdOik8uKxaQZ7TCpcmHMNQ=:jDavD6Ld26pC2UoZHZIm0lSYONMnsGz8PxyfGj4oStE=;
X-ME-Sender: <xms:UhUmaxq0Svya_juzWZasHvPvnxtT9Q3lG7xi0ovekbrrALEyW86tcw>
    <xme:UhUma1I1N6PfLMukoMGWst1VChdfrkChqpssK1U6iUN_gxRJbKNXXF4ZtBi5mjuDV
    v941ZPQC-5vvLZ6HvWFogHSVDgt_VZSNASk6gF-hBSzLTyoBKtVMQ>
X-ME-Received: <xmr:UhUma-QcF5HF0LEgyrlGJCst4gqecAn37uP57yw6M7mUUuSpCDec_CewveNWbQvuDsegcDtGdUOb8W_duRpIvnP7SVHSdRgV>
X-ME-Proxy-Cause: dmFkZTGKXgxfEGuSByy4REcPMxyB7fR0uYqCq6/ywzV0BapYXAfAw38c5O1CjmzYs1eUQA
    oij6Xa3GIGqmZhvV+O3asZjRylgKx5RDBbWsJwpc6xbUamw84+TV4eNju51buyiJOPEXsE
    Oh5NubI3I4dbDlFNc59imyO85QSg1Qi21Y+s9QQrAuCJoVkYrie/H9zB9WER9Nl+R8Z07h
    Bc+bHpE3hxhgo/Z/MrG9QyXlD4cpRF7Z5TjXDHzPiqNaqJmaM2a2yVi7HhxJukzB2F6WZu
    +9hIGRFcXYR7sFWkZjfX/kRHIUAHPYg7VFH6Qxd6TE5zb32IV8+gbi2BV2ixl0RyGk1HTb
    Or4VOD1lCyyRNuG2InrJB0KhAyBh6ZIbDa6YMtrPaBRZHB1noKoSfZrZqwexHxH2QTFj+B
    aoknBl9fyrASArBwJV10qYolmWyf87y80KZlWd1Nkys5rmntv7syn3k5xpfuslYDGg60i4
    We5CqDcscl6blBfD9vqpYI5tGnElmkaebnQAyB8Mtear2cyOJk6LdcUFkzbejIQyfVli9N
    vAd9sZwjxXeYhTV56a4bHHi7ZA/HScMPv6rhekP61GLO1vDSCk448KSZuBAFq2sDT8+YbS
    4NppGoe5NXLcC/eGiyMmfYR82EGAKg3kDGLc/Dq1ebCv7Mr9uONYe6kN1Mcw
X-ME-Proxy: <xmx:UhUma8t--OgkUjhkbbe3qwuRa8m_sGH_2yUKNWj0MhaHqQ08hlCoCQ>
    <xmx:UhUma3amFbfgFWdlCiGhG6WBnQcWGzQ5EpNkr1Fk2jkYeqi8450qdg>
    <xmx:UhUma6El_yfVDpH1KRn1zOHCFfyLvm_hI5Wb2M36Nqnv0EOk_wgC5Q>
    <xmx:UhUmazwGodrBitmvig8ukOh5wpccqtBMiAAMztlz_1PgHYjVdbBFGw>
    <xmx:UhUma-Uw6eueLU3skdAhWvNabR4i2SA62_3RANhw_if1u4uvGOvMyeCa>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 00:25:37 -0500 (EST)
From: =?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: Re: [PATCH v2 2/2] arm64: dts: exynos: add initial support for Samsung Galaxy A6
Date: Sat, 19 Dec 2026 06:25:17 +0100
Message-ID: <20261219052517.166108-1-kernel@lvkasz.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-279005@kernel.org>
References: <sashiko-outbox-279005@kernel.org>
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

ldo25 powers the audio codec and ldo33 is the sensor supply. Neither
is described in this DT yet, so nothing consumes them. I saw that the
other Exynos7870 boards mark them boot-on and always-on, but the
vendor DT for the A6 doesn't, and the phone runs fine without it after
late cleanup runs. I can add them for consistency if that's preferred.
