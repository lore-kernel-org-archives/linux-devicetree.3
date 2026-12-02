Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203856;
	b=USZ1iRDTfn5fesXI9LieIizgqsr4V7RoLXtrvs9uvrmoxKzcRyC166mmGpdsUWnyK3ol
	 zfsKnqeJsNjea2hTz8eYBHVy0mUkw/rqgqnVW7afXfiyrTAsej+wYsDUZyPqRpFDAS5FA
	 6TmhPobzkF6auJjkQbvCZtmI3Jj9fMxuK0sX9C7AgPU5fwbMJWMie0/DptcSrJ/X0T42q
	 6jtmqENwEOb+ecZZ82pkynFFloxr2gbRnS/jiqsyZoiru0X5iD2zpI4r0u0MLQJ3vaRk6
	 +gfLOZ+el3goxzlxqcqo4Rxu3gp9vvC6u3Fud8pDmSm2JPFPZ8xlrOQMIbKMEdg6CbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=;
	b=F2j4y05RtbrGNGt8bvR5V3ydoF3QjXiP8cGnuZ+LHZel5dgr7baGxb67FwVRMYfgT7lv
	 wEsxevL2sDYLOJPWaaR2DKEEVQ5MT3xAkaBDGC+A6p2B9G3IlhI/73l+zsgSngQof3+iA
	 Qzsk6SAPu1F5xlgW2uar9EBIwBoYqltYM/JGKVTgBjMDwDMtAU5c2A5rKdSpaTnfnjV+Q
	 GSEAlzCPeX+UB4n9k/6BUUZLm91xX/u9DHTZF0qS5cwUNw1gEQT22FUJmb8NgAOvryeBt
	 Qn2OCsNYSKfk9NHj0ab+dtWTMy3KPQJbnMubfZI9rM4qmIDlVmrQuQvbPcvG1iB+0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzcdmHJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F04606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzcdmHJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2440789f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203854; x=1796808654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=;
        b=wGzcdmHJo8ICO66WEnpwrnNJ87Kk5jNIXY6bd/NjSvkrRU1laS6ZeNGVQ04TOblUmJ
         cyOcPmzYER0/3E0CmMjeZbvIJT2C1LfunLQx7XiuHPc9lgei3mPy1Uo94CQ2UanjZnAO
         RKrIpfmFDShzfy2DBrOWnt7dFkLfCZvLfiGmiJN1rTvtViUleqWr2VtJmLTupdjc35iF
         TYV6nk4ZIJOn/ofUs2cgdSHDzMOzmEg/4QAtglaBhQ0V2WgcHnoexPNHPLo+dWfRPa2x
         05YH9WTDIXJTfZjTxfWSDdMKcqQVfXN46mLJhBByrEIL11vI0yiphG4iLZRE9xJusuiU
         PLRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203854; x=1796808654;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=;
        b=E0wC+UZbZuGfKBlNBRuzoZs1+QsSDtEqZDh074aJfZXl4nn9pFH6AO4DKtgy18wV2N
         C2i1WwBnlW98arbkfjPe/9/M8GRi9JGGN8NMo4IQ60VoJW+MXiGTsi05jpMMH+z4EfVl
         zCXHMx6DZyr3A1VnEF3TJSpD6/2ErOfjHJyGN1PQPDesaSbD/eBjsSyHGGZ9zri0XAOk
         /IW/qgwNmhYrCZY1lxjv8Kn0drLFb/xx8jEgC7ptVtcdZ7MD0po1KYBWn8WR3t6j6YWK
         2ueVioaPQtxz+jSaTVeI9SGaZtB/pzDkSRfqrj6+d3u2oCAXl+y91egcw8yda8EIy8MN
         ZNXA==
X-Forwarded-Encrypted: i=1; AL+hErEgOa4U90pwbZJ9bTDdi8l64UmoFoeKxiEeNWFAi/Lkt+o/X+U/jvxH4cp7XZFJ7xx3qOwrFEQUrdHQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+XUaNbG8cl1n+o57bQOzXsDDQvlsdwP4LB18VVgN0T8DrCYGje
	5xkFGkRv29eMQxkduXtyYcYgXfrJE+rTuW5zAImgR1by8HERgrQMe0ZG
X-Gm-Gg: AZFdTZfJ/4iOnu75aqTyN3yqGigcE2t9uRSub497I8KG/nic2sQ3vOFhFTwY7oBaWBJ
	x1rkpyJvYt1R9DTdT3Iy/0nggxUz5IbM12/tTMVAtPUw0XI+PRAHkydcQVANMFe34C8u2vRsVPW
	WQfIzBZoBTdoSFIpUk7vVSgUWOcWJghf/Ym4F4DZjNaGFkOtqI7hsbfwnA755zMyIMgJUck/tD5
	NmLGVFuXxgyt0rVO/mHXTPCRPVvhuqyJApRvflwY9tSxm5stJF/0v6qAs1ISfKX60HTQuur3Cdw
	4qsyzXWWNVc0+T5tE1XW5m/Fp/QhVeYaR+MmSGkgZcDgtjlYHB4U/sHspBaacAT+/3oP8IGswdx
	im2V2xzFfpcnmsBSBm1tRAWP57E+gbIQNs3ClROKPMVxTXZsodYF4/jSwLVkiBVao1/o7vwl6/l
	lA/soM+f/6MoWxI/aMy3rXc1sQgeGgXhoyNTDKKQxo6rU440fuCw1t4zuTfwn7sbRM/HgDAH18f
	B6y+sGrGJK3ioqKau/GvatSBPAHtMG31Oi5ceoyN1JpGhT9ehJpnGiWN/m9hk0113/18s6tWceH
	asZJHWakI5jELNv7wGK1xIh2b61NbsSJ1FK+sp0RukcCSJP8ERJS2EIPMDYXXgKwPTjPIljky1J
	W3KpKGYHRbsnPgXdGsi+JKbk5tzLWQg4y4qPBRw==
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4aa55bfeb43mr87422072f8f.12.1796203853485;
        Wed, 02 Dec 2026 01:30:53 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm43899444f8f.12.2026.12.02.01.30.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:53 -0800 (PST)
Message-ID: <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
Date: Wed, 2 Dec 2026 10:30:52 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> This series describes the switch on fourteen more BCM5301X boards, makes
> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> MAC address can be assigned to gmac2, and disables the GMACs that a
> board does not use.

I'm sorry for joining so late for review process.

I sent replies to few patches but those incorrect things I pointed out
are present in almost every patch. I see Florian picked those already
but I'd really vote for working on V4 if possible. If not, at least
dropping 21/22 and 22/22 for now as those interact a lot with all
those messy DTS parts.
