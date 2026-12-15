Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338178;
	b=3CqmPSBUnfqeMBTzUKqNXtJ5127WY5xJBN2bOQ1rIbNa0Wn52eSxRAvEYR0c9joGt6wo
	 JUlUQA7mUi2FKWTCAPw2DfPEgcR1Vse4jlU69cFlbFp+CaUj/tHwY4Ut/g6F7o6vaPDsH
	 p6YYtZfuYjsd0WYK9F3vgLipNavMC7IgNBO0pCJyspn6w775bCMeWlfDsyiX+GKzE8y9z
	 uOMYGvyRQ9JJAUNXyVf8cQREe+mKes/Qxhoki+iyfr/4l4rjz0+udGhx1uiFeEUH4MKJB
	 JkjoLQ+yvhl7Z7JuiI8TEhhCccLtwl3mxUDoGB1VKLvosmmgnZDBBtITtcKRZVyVQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
	b=exZKsiFal+Ki7lZpr4k8VjtbUbBJ7uzXvWYFaQm7juCos/W7CguVvztIQU6DTlJCrcNQ
	 XqDfmfINKAP0yLQuOjz1gUAeuh4YHHu0JWEWGxhT34CJQc/Ml3aHBMzd+dGWFG31VZopb
	 F87glO4V6M+jRSKwDams95LHSVkPiMDuAfBvUPfL70MUcs5ugJpV9yEx+UCSq+6pXlSn4
	 kiXU6VoZSa2e0Q1+69zHCfD46bVNAPJwXl7eSHEeoAjbddsVfnU9f9HTUcp6mpiwA5Q3s
	 2aI7Bf40+HWIKJ2LHrMeq2897DQq7YQWBtkjgd2VhNW52jxn+Zz9SgRYXTPwAdv5WkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24857606A33C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24857606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ee895fc8so105305166b.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797338176; x=1797942976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=K+ceuBLPhVUZ6CImK6EjaUscZKrbNvgtrFc/KHJrPK2mCiBhLlX5mqPp1oXCI7vVWy
         8UqVFPvUE44ZgXzDVJpmsdKiHs6i/N5KCQLsvDicIbGQlmrCbNxieLzW/IMyoU7QX17t
         JB/Hc34TPUaEzC5oJuaDFcsgDne3EmsNfekKIfbrNXqiKHhSLgQblX2TGjemkoqHmrG0
         tzT2V0npirF9G7z56XTD+p8RnfTgJt/FSc1BSkGdneslBjd+9LREUpCUhpv/c563i3rI
         no+AdSs+ahQU7F2h7Uw9PHoG/0V4OJ871BB38wefMW9UO8HkV24dnOs5XTCwJD0XoSVL
         GpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338176; x=1797942976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=wgnypS9/lRBKEKFn9D8qTaHujv87yRcU7HNmJnsbvQMUun/oSfp/VFwbKIw9jk2ZwR
         pWwBcu7mwlyRrvVx9twNCOzdn3o9sNqvn5HgWC7wR5j94HpJLhtzZPADAg8JTzc8QMnV
         hmN7cL1elnTzNCndCxHNoYKbH6K6cUiUWymTHIp6lNc6Wq1pf3zlkHfmrMrHkMCn1hK3
         cNYiOBRtxPCgZp9/mVCFJeRoWrNCeQJ7fxyXMwPH9CQeoftgFzFgfcpkKCHgQXj2Dkxs
         rqgbQ0uOi5rFOIHCKAZYxIMwicjzPp/2A0gcwSgi3QcQ1lLyLMuwp47Qc8sI6klM6mFu
         aQvw==
X-Forwarded-Encrypted: i=1; AL+hErGbygtCXH17kLxSbOpREyz2R3JxCzKgSx3Qpcxb2sBL7fZNB8RWHhojKUwl74oEQVJ2h6Rac4gQ2Rzg@vger.kernel.org
X-Gm-Message-State: APuU4Z/QztVUA5R/irw+wmJfZKwa3JkILCwWrHvV9QbIgOo6rsS0vWhW
	N7VbAr+hxZDNPJHDSnB7jUW2xTRb/clIBJTCc2DrBY+ebKkMiOIX0NuUSHnx63utGA==
X-Gm-Gg: AZFdTZfaiYGLG5Uo/zc5AVTan13gPpW0tat/nUEQ6EwGXjg5ET1oo1erQmMTM/mHhCs
	y/rbrHghDg5cqfk9y7xrzHfHQTCXPGrvTccXHXO5b1VFY0mMO9U5Mwzysne4smKRip76D6Q0TTN
	cAtZvt0iLhIAaywBg/ckhsjdf3QV2KHAd+Ieso7E9Wp8G8HVV3FDz/sv8PBn58t5t8P3G1sTicr
	SBf7TTmx+X+v+bqF+XVlS5pY0t+401j8jo9YQFn5mnm8Fhpm4jKLDj0J6FOpdCO+s01SW/92zjf
	sulO5nTpM3g1n+cRrxyNPurMrOuuG8ryq+JWb1op1kRcFpwsi2I3y83PJvM1BTFCik7TsPZ4p/c
	UPm+Ji+G8AwEbQ7Yhfi3gAzUf7ObRr2/duXt9F2bvSyvAIH+i4deTUK9QylfipassNXYi1UUv2+
	22RD3x5T2tbqTRZVwjVjgsMOiy8JEdcaVVLxumF2Vtf7j/2Q7WwVuZFJWv1ZZVDED4lDL3JZBvr
	zYDIqkUel/cMkuZryTWUfmFswG2xIo8xnzSybP40jSKzD3L0CNz9WGbVYET0ff/j5Os1Jn05ORh
	FL4YpNs5/LaL/PulHZloK/qRvYWrXcriJW22bLfuyMS0QYH/LSwz6I4dmd2t7pXAmFeWid+n0+j
	i+bfTFeMteJxPbPoLICuOff/jkLuzc0MuePDpIHZUZ1zab5utQ5ehOxq3R+6X8j2Sf7zpz1Nvd/
	wp4f1FHY/Eor3blBVRyhDqTw==
X-Received: by 2002:a17:907:6091:b0:c55:7351:eedb with SMTP id a640c23a62f3a-c55f384cf92mr689233966b.22.1797338176307;
        Tue, 15 Dec 2026 04:36:16 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:708b:b0b8:18f7:2be9? (2a02-a466-4d7a-0-708b-b0b8-18f7-2be9.fixed6.kpn.net. [2a02:a466:4d7a:0:708b:b0b8:18f7:2be9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee46sm54009466b.44.2026.12.15.04.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:36:15 -0800 (PST)
Message-ID: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Date: Tue, 15 Dec 2026 13:36:15 +0100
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
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/07/2026 08:41, Igor Paunovic wrote:
> Add a shared simple-audio-card routing the receiver I2S DAI to
> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> the receiver as bitclock and frame master.

Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
on the "RK3588 HDMI-IN" card with the right frequencies and level, at
48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)

About the cold-start issue from your v3 testing note (EIO until a
video stream has been started once): the driver sets AUDIO_ENABLE but
never resets the audio domain, while the vendor driver writes
AUDIO_SWRESETREQ right after it. Doing the same in
hdmirx_audio_setup() fixes it here: capture works right after boot
and after each replug, without any video stream. I'm sending that as
a separate fix to linux-media eventually.

Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
anything else for those? Sorry for pestering, let me know.

Thanks,
Ricardo
