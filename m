Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342123;
	b=njPxNi+Hk8f5itZJrzqZiIob5LGEz151Uk+XZFoS4AcinJi4BgsLLI716btSXtMBiIeF
	 WAIiRYxO4gxOIZangledTUCXizmMCSGa76cPDs21Skt51akWaaErFbXuRMzWOUj+UDqJO
	 9IiKXzWdIUaFkYheUSS/hwxEVvrMvR1C28EJHN2ikZjjFB72dubQ+3qTgBS4GZnAAJGBI
	 L6QSphf2j1flWpTTKkeCz6lDoP/gnMIfxfyqnlx9QMX35gVUV0ih+RunFrdXIRUcK0Nwy
	 YB9YODlZpBgSe7D2bsXKfZ4fZ+OU1996GwHhSbCAG/Itf3Nd3QA7X6Wd5AjhBwcTT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
	b=ofxpmKtw/42Lm2cPJncZNAxRh4trLaIz04TndoCBKN7yWMxcgcXXORHVJ6LDvFIW+oN7
	 MikfhyKnzq+cWZNSKIkp3kFejv045MjGjwPtxHKNy9Z93WDRiIHwEm6naf2fGQxgtIhY4
	 jn87ZYxMHZdKquj9q2sF2G2YKtRkx3iVlLBV8kKemHr06EF29v50rBDZJ9AnUEYyI2+SC
	 ejzEpO4xqDwqv3DgW3g8AzDXX+glAJvOMZ1RhkJHYUbH710SFNLqY2rop4XoHU5GJTBfp
	 i2GCKxcCRwT08jvo2XE7ZiaFtA2o9N2OHkgEUB84QApgdNc+A7q9RNvMuxvuS/suWmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4770C606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4770C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so10478045e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797342121; x=1797946921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=E9NfSiOQzcFnVma1p9/b+7MDaOinqt737xyVaiuOt8MkI3LcPWFT13aZ9MrAOK3bUT
         uNu4dx0STqI6P8vhoKyQWJBNzgBuxl6UpD8/7++5N8PbS5gOJY6XbA6VLrq1+oj6LBWQ
         dbCNarByFicnY302QBZyKONSDI1lArMcs+8sxEZQ+I3dLYZRjJcF3LYLLVg1PK02moNv
         l5MfjxlfbCS2JHeH+UdBqcmyJy1XlDRoTw7viaqZZ0xciXJ/NIAqsU1XmMAodC9Yw/pN
         D9dcf3KoNpEeOChp3qe6WCgXosQQiZOI5vt671nL8ZS59sG50rORIcQaLVy9QarGA3R0
         5lWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342121; x=1797946921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=uck/L387J/ancmUntGHCjRRWuuxqYVA06vmsCuRInBAccpkGSjnp/hPEBtX1T9Rudd
         PEVVZ3Lf+0OAvSFpTFO7laRNinBOWJP9mDM/Ds/u9vhyVWg9493cQuyqU5c+oSpsYeHD
         Ty+hsvf86pg6W7INW2V9uY372qB5s8Bak5T1gT00Hf1cQ2sFjtubQNC+owsDBk+0vfr3
         p/4uRF1KlB1BNVOp484Mp+1WvqArhqvgx0O1eLrqxfYMH7K9xRHOppTnnA1A+xL8sCq5
         FDrYzCJE5waIFyIF3Gn4Q0ywO9WRolliVq4QCp65DqrgAYiG+uRWdBTDQ1Lq+b8EtcAR
         uJYg==
X-Forwarded-Encrypted: i=1; AL+hErHVOwA+RG1lqVhSY2W0GAIVOS+LuPa4shw4SoHqybtcDX/2OSGooemFY9irq9RvBQcqusfatCA/E5qW@vger.kernel.org
X-Gm-Message-State: AB4q+uHk4MviAH3hMOVAuBURVgdidB9CjowNzEnZgcSSHRLUKrdRs98P
	0+g8GmtmoNZJ5IjepTZiIk2U78c4T4wXxBJwZfxE+DRf3ztVrN7hnTHR0VAgxBoCQNQ=
X-Gm-Gg: AZFdTZfIroBzhpzWHRRsZCuZGAoHQ4GrmSCsXdxzD7u71M6a2zBRmX7NZf6vumLp8h8
	OjYHYsd7EcNsjAp+5KAWcblszfaiQVRSRWZu1TWXgGRoLe6OmQzQFntxRg35xP5VM6oPTpSCf9y
	Kk4G33Z2p0RTu8Lh1sTrSLzCNjiKS39Kwg9ecFezv993iRs3sIWKJ0GMG0/2odTabTFcm6Gc7Ka
	FCrmyY7uchjrJvNGd92QzMG5dAh38QnzRvsYq8dIzo0eyw9EoypKDUt7ESnrAmvl12lH7WfEPMM
	srMEFtBnWlgP5BYU1F3n1lSjg1IWKrGER2hOKRQu+5Wa+xnbe26lMmCJGvWfjH/PzntoGVdpgjH
	DolicRlrg9Ey+C9M84npxnQd0/b9wQHw5iHXOkaUS0RBWOK3ertpwqrteHrN5XkR7fQros/tcOG
	9FVahEqTSaqcQH6ZD3xhuz75BttV12/4se+em5KS+khkOm7Uw/6XHNeXtW1YQrbTt8kWrQ3BnBt
	fCZLtQrstYRzWXkvKj0NFeWBPBqfAd63JFiT7SdbYTwLyXIqFY53Z6JM+Rlq4CHV/3BoM12u13N
	zaGzSSSQeZBTV4KUju4Kp797Yl3UondKU21LKUBwVTRhq8JuQt4zIAzqKPA=
X-Received: by 2002:a05:600c:81c5:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd9136433emr9092345e9.11.1797342120676;
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm71511585e9.13.2026.12.15.05.41.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Message-ID: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Date: Tue, 15 Dec 2026 15:41:58 +0200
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
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/15/26 2:57 PM, André Draszik wrote:
> +static int acpm_tmu_set_data(struct acpm_handle *handle,
> +			     unsigned int acpm_chan_id, u8 type, u8 tz,
> +			     const u8 *data, size_t len)

nit: const u8 data[8] would match the ops prototypes.

Fine by me to go via the thermal tree, but I guess it's
Krzysztof to decide:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
