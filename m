Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893468;
	b=HKLBVQq7oaFmcMEv7sTZXBM9sWa7oNtwKkjRFTIo+N9o3nzD1hVES6Z/Ltw26WS4OaH4
	 hyiNIgE7if9SLSLUnmjueGJ0V0CjEh0M3Z6J7G+4AMVtA7uKRkQaOK32OD06YnxEca/By
	 DBrdyy2585IPXCpiOKnuw9qi9Xp5aRfa6ISrGF5BOJ4yhMSh+1piBFZTDwtg7HUbYVb3s
	 ZomJbL+4j+NvyhGKu/x1CT9H5ThRMbf6520+q9lym03nsozuIkq92Fj5MHd+PmbCVyDbH
	 +K1HMa2MUIqUSq1orWDTOWK2MiaJNBX1MezX/Q5BdBcLcAYBxAytS3/dwc1Z9wk/qDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
	b=Z7SZE9JSL1s8BU0l69y90M9rxLQj4L85WF4DsmqUTKIzGNxt991nICL14l2EM2ghGof1
	 4VRin2uMxfnXkwbB2hp3dt5yFU10HZnWMBcQ9pgccLW/2XbfUZSxYJVgi82mIzftz/yAJ
	 5iM+njOgpxPbe7vrZq/xHYu8wQ29Tvz0v8memUIZUBYYKpXpnNRHLt8H2qukAgWgExM1G
	 Rj+GbIp3C0BVrPd5oSqXpgECIbrCb75Ay26Z/2waoAtzrFk3qr7YUVmjfI9PlhLp7luUC
	 7uzQLZbV9sJd3HJy2Pgpe+zeogizqsKq1z3tJXX21UQYjh4WyYZaSnevp3GarzjMuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Xu1bQY5I;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACF4606A33C
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACF4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Xu1bQY5I
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so78951f8f.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893466; x=1798498266; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=Xu1bQY5I+Lv0sDV8gsisprxyLMvSCSyTnOWYtXJc6rPhvAjmz8PBoWt1ZqdJYfDDzn
         y7IaMchZfEw1w2GS936wAb5KtsHI9ddOy1K/8QJIBglpVbdWFX1r9Pjt92bcTvGh6TXT
         iT9AQIKvRJPSgQwYSKIYWqu7OTdcGxv6jHqjklfby21MmdFLjw9J70oKMpQX+/wvgIpo
         5tgWZfhwGsiNkDZbuKFLY19/CeSqm07a02vT9aqLl6I6ggSWAYpSc6ptmROfExo7EIVP
         UuufDpJNa56XubqUzLbGInEJR5B3KCw2Z5PJqpTlrgxvGxgucMWxcmy5RSxvEh7JMXIB
         xg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893466; x=1798498266;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=gtowClggyzVKzFri8j11K8zXqZuAgR5X9zIWeCS7/9jQys2uOwl0rPhYovEwjcSLZc
         eHxgytzuKeuAzNQAlt1HLBr1GXpAh0sc9ztXgUqM9o3SHK0yOfZ8s1aqNyqhbqYqWjUH
         w1fY7UAXKE8bbvi7feX42IhF+2nJeb69GHm6+PZzZ8azebM50LMl5fdlWJxejTmpaRMX
         ZT0b3NWS3a6Xg1icqaMzL+59ycmwqY6pHnjc5Ad5xvQ0yJRuyhW2dtTlglJGd+AIiNEK
         kfYa9eGY/ySqmqtO86Jli0ILW6pWXyxTfEuL6PiNf7Bgeg6XYxXQ/giqkqpgCLvo0xuq
         tQ2Q==
X-Forwarded-Encrypted: i=1; AL+hErE3RpHAeEKIXXznrwmHRvEogXGCA8ttbnXDMakfFZG9QMRYRRNTWsowKHOR7WFCFPbVDPOmAAq+LS6w@vger.kernel.org
X-Gm-Message-State: AB4q+uFai73mrprPFiLa3ZHY7Dj+FBvY5RbMChjKx694SqXDfGYT4oh/
	WZ9eYGFNWCMoXH3h30SbtmzdBDFX4wT0k4Nz+BoH21ydDhuGpC9nZBoTRmkRLHoO3Nk=
X-Gm-Gg: AZFdTZd0935TzqMUMoQtpy8N3QmxNiiRH9jNE3G/WxwkXeRBzRmygWKgYuM2M6/Omrs
	jL8RDQqIBRDRxMHQmtw2WPni81N49jVnkIp1VZw0gf+ZCYTGeOVlvLI8YAiF9dnmL0JX4NzByug
	tVyO6YhswBrYUV8f0Wruw3FyJ++AAAoWBLENsHpmjMMNMEt6uSPTy6R8PU7pHByVc2m67o7fXb5
	1O+c7URiri3TCz0rOrsVeJ+n/bHAsx1QVfkrihfe3gAHtEg+yjnwsPpanjOUqccMnzX0ntGS1oQ
	zlfp9qx/X8/hQreVLKKUl0X0UnQaDxEbt4KdqIPpSJKUncT44ZQYaZK+fu5wK5x4lg37L0nJtwy
	JqO40eaFRQDpI0+RpSqEG7pYQeZDDonNaU3wpdbLECsV0em1g+HiosyzXCrHuHHNx/T0LUeBA52
	9Naq6W4WdjiEdmY3u22BW+Oudwkz0ZTJCTmpK6EXiOywslDIJyGdA3b+rYw47Br3y12wTILNitZ
	cVT5DXuoiotXuiayhPuoZr6G4AP0OZ7Nb8MKzYyHvimmFEnAXK0gPC4hc0UAPwQ2LLQMoz+6ApT
	f78LJjll/fdU2/grrlHn1z94foUBVyptHiLN8cdj0mhodxUXmYKr5JUw9Nmljlo+UKLHKCaQK2/
	C+8OazSqpHebd1Dc=
X-Received: by 2002:a05:6000:41c4:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4effbcc016amr238675f8f.17.1797893466177;
        Mon, 21 Dec 2026 14:51:06 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and
 USB virtual hub
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.3190608037502649634.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=320;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=39SU0qHRdhW0h/lFf0PWn6EdDeOGJcYR39SE98p/hB8=;
 b=RZAaGBcw61ikmVCgdjsKkHNQwNdZQ4ABMX8ExUzlliV4jVUeu8JzRWrijxCtBoYT1EI+wr2hA
 77rZEOHG78uBZLMIogIexYumxzhz6C2fVVORDCeyq8rKjXeFVbOlcT4
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

On Mon, 21 Dec 2026 23:09:27 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Reserve 32 MiB of CMA memory for the video engine and enable the video
> engine and the USB virtual hub, used for KVM over IP.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>
