Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040839;
	b=mXXDsDx1sIiG+oudLcVQanpN/i/X1Ni/3sPFBQbNb4kzhdWCBId8Ez+wnIzp1V9qvNbf
	 /Va1t/nCJkzEj94PtO/mRqb0xS6wlzb5RHJNcEhAr3RWa3dXymRJZzJ045XF7sws14MEO
	 dLT/rSjxYV8snGl7WPWdCf1JvHW/BRk/VUM/0dRj6s9oImEwzRjngtPUvbJJIk0ldKmje
	 YZggI0W+hxJY+sd4DpyIuUpfon9yKCu4tDyZm/6o9pS8wzkAoAMRL14fFEyLhak/CxTKJ
	 H4OXLByK/Gz5Xq1BQARuGHDpO3e9/YGOBaNnsOO6s2NwVGhALeoh545HFAZTczctS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
	b=xBsr8lp6GSLXuWDe0vtxCPN7W40xUltLDTCLZtcQ5cNSXB2rJLEWNwrlLwAj+tAyeBpG
	 /pXP057tVLsWB/+amcpj/P5E4UUaqo3WD1F8BXvkVgkf2SoX0+gQJlkg918VQ70DIXDb4
	 MQ2/YCsAhijmx6Wu1bdZZnKL/FlYljllYVv2XDVt7P7MacBM02Yd3vNdEg7+PttVhZp+T
	 RdZXTZavPrrvLq55SdKX7DQyLS0frjPw0srcSL2gypz4NH/Ad7P0Op2ktfgcDqkbLit+w
	 bS60DaHbV95DCrw4nPQyjaiwmbpt911YtPRnk9iE5gV20124dUS1t1IE5spfe2XoztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE85606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE85606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f09190e85fso2813945ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040839; x=1797645639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=WGSdmWwpMx9m6KmWH3nmtkalvQVA13qudopdJdSSPu0mFC69cNpbQndc7c1ffUQQRA
         Gkuz4d6OiuWsQvkCaFfucA+c1A0JlhdnKHENbf+KT/rB9Z8wHUyo9i8yDBgCD9N1SA4/
         v6wqdSm+ADgYJns3KkBcBtGPZGNvHE/MQjv6khUeryPguwJ++L/bwP1Hnu+2HXBtjwFo
         eRHD/bJaoptpcgMWfRHw4ajOJSpmhHCHAw4UJX54SNi4Da6eKtvDPcfKRX7PBfOlAKDC
         LrIwRYKC5SsT+VLxh6qB/2AWkktnlBzdSyXO/Tkuv2ws1veI9qu0o0/UIW1llfxq7A+v
         uWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040839; x=1797645639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=L3SwrjQfYmt+NZL7lZaemzGMNhApogHOfPWymndY6+deOaOxtfQKtt+ULdzW2y+VEr
         GHnrSsSAKS62nfXvPM39ST7Foul/AxIfeaUIYGflrLfYV3Y5/sVUqAzWtRusiPqpeyVl
         z41YYL1DlGTyA8RPw3OvyF3Xlb824zpDgifv3uuPqkDz/ZOM9sC4r+q4F9YwAwXdOJXx
         sUfo/te1AY7XqeAssvaGN7IyxLE/Zmp0vwiGuDxv2kuhOUbVQrfs1gveWZDQBjpmahfA
         Yls4G+EtVrORueS7SywOkuJJrhfJL7qFlwxWeG9FbBHUNBOpEh9cEc6KUa7PThg+dnNa
         saBg==
X-Forwarded-Encrypted: i=1; AL+hErGCW0Vqd/jibtTLZPmhC69gRw11qihuMHAnHGX2/qxTIHJlUit3izJJ0zimR4nmLGVjAPNZ8j6tcgIn@vger.kernel.org
X-Gm-Message-State: AB4q+uGKA+jJbP+2AahbrvMXkuq0Tg7ADXKHEyap4r9ROXqb7PuAVZTy
	Pp/lCaarBFZIJKsoFnJ54R1uGgSV8ywE71Olv3QrKDFE6UURGHC/a0U6
X-Gm-Gg: AZFdTZf++OcA7rdWtgR+LKeu7S5PPgFLtw+IVrblGgPeNF7PUVmsSb17R1EVoyLJFso
	qStQMdebolbcwvdCR20jltmG3M9um1jgZuCSW8BYWp0K9OuOfu/WG/QsDTvWW0hfs/RZm8aE8/Q
	yeVmGH3fvFLhQjQgBjw6yokdN9bBuffhUIEvqhqwcVPkz4fDdd7jHXe1Owm0+8NyabvIOczj/7z
	Li8Sb4uNrkhT6tHJ0QPxdMgXZkdVLRSLUgCBIeHnEfIxYLztGRPANm5/8GH0TMtxE3WyQWVcMG3
	UwY5FNsWuAz5OREcepoM/9tuxvh1CcXJuZ4M9gCJkh0xmC857YkE7z5ADGnJLJ2rquP2zeCeV5U
	LETE2zh2ZIQ0LyH41LHd9Tl/FTaQIpwgQcprqmLR7rAkzHX4WDThxjpCTCGQvEBBdPCdmvumTvJ
	ZTm+jVF/ocf8H1Iiyq11AyaYQiGSA2AN6T2EpJukEVFT0ERIkhd6BGbQ3G/p/K18/VnzwxpkSAO
	CvrPESWu8M63N1jFZFvXHWIMx3mTBqQsl0s6lHc8R6uZYLM6Wm5Hx8ipHG/zw6evMC+2GbiH1fm
	Curd3Ry026Q+nmvEp7aQdaWxR/df01z9
X-Received: by 2002:a17:90b:3e8d:b0:3b8:adaf:a9cf with SMTP id 98e67ed59e1d1-3b8c955dfa7mr4950035a91.3.1797040838503;
        Fri, 11 Dec 2026 18:00:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm3770084a91.1.2026.12.11.18.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:00:37 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: fshao@chromium.org
Cc: alchark@flipper.net,
	chaoyi.chen@rock-chips.com,
	clamor95@gmail.com,
	devicetree@vger.kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	mka@chromium.org,
	rudi@heitbaum.com
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Sat, 12 Dec 2026 10:00:31 +0800
Message-ID: <20261212020031.798079-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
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

Hi Fei,

On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
>> +#define VENDOR_ID_XIAOMI_PAD   0x3206
>
>Use VENDOR_ID_XIAOMI instead.

There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
vendor id 0x3206 is registered as:
Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
vendor as VENDOR_ID_NANOSIC?

[1] https://the-sz.com/products/usbid/index.php?v=0x2717
[2] https://the-sz.com/products/usbid/index.php?v=0x3206

Best regards,
Jianfeng
