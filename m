Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124815;
	b=LihoYGuHSI8kUoY5gKAHWksktxp57qn4sr83Tjnh8dSASLhIvPKjCikFWw1bVLpRhhap
	 rcH1qICpPpSS6EgfKmP5d3VaQyr3CfRE1dU326TedH2rXKy3StfwJOrnHSuuHx5Urx5pu
	 AAYrQuqfTY0iEvUgRsSepbuXjVlHB/CQAVYt1UPop741qG9GXBmtCdXwmzyeWgBI491pd
	 c6nARs+Vn8Qc0I7SBH6spYW2SMEPQJWJXw19JK7JbF5dfxL1EsNFMcFhPDOgcOYiBqWPN
	 j5iU1mArF9E7awPBPsq7bOPNaxKgmrwaPvr/gNwrCLM9SANd+c7qSJ1Jpo38ODZ9XnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
	b=U0HgHMME2X/fxWcbOEwATbl6d35qL2NNX7Cr4wpRxC409h03tlbLSq2/ZOuQOfS+YEO9
	 R31C8WbBU6d1oNVmARlOOh94oCNSrXbvf352QKlcQx9xlbryzCZClAHEq3YkbAAGuPuip
	 w3YN6g76dQfCDhu5Y6ysPjO+bgappgeNpWVlmxxhwenjPhuPg6W1XohdQ2fTfTNltT7Gv
	 eDNBhDFl+ZWzb6aLX+cqLA8kd2QaOpM6InNGkuGIBCKkdjInMmIBrBjf0gxGujKeuR2WO
	 aDHx5nEbbmVGXDHFWvjN9cvYxFKmGaGSdNEM8LzZFMUdMIIQJknrAHg5pHoUKNnnhzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A37606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2798941eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=XBklurul3oJCPjP0n4O9bovzJf7ieWhQh+Tu8awD8vaSRn18LsnQ/xuHVICkUyHO1Q
         OM7P4ofkYoi4shsEVfkkxMwTBUCkfV/w14r91ojf7TuLQ9uBxGPRFWaFgusg2xmM+C5z
         rX0yf5+uXhKFlgoPQ7GaNNP1m0/kDhJ+ibFNYjnF9PeiFqiD1W07xr/lik8tYzf9PyyP
         bG+2zK96j+qOW2r53u4zJ2IEzxDT4JwOC1Bk4oP4OzJ/n9t/7m5HFuUmrb5T9ei/fsIR
         ryrQ3sgLg+J3oDCd+9IQHb57y8kWKhqBDFsyO6DGCtzmI1DmqnjNymMozA1m5A9z4uoc
         8GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=dD8ugnutu808dOpEZsoSORG2zanynOonUX8nTNjWS9MQAHrAWSzq3RwuOvWS5SyClP
         Bc8yZC9arUuREAl3bab0OM3e6C4TG4hnNv85z5vkIUXMov1b01+Qzzpt7pFqlINPn+6d
         GIvRlkTqGHMgeLQMgv7YDyswyze/USocsLgTeDHo9t/0fQlrBu1EIjamei7TU6oVmWM7
         goUgX4rtEnS9SL/JNws0+zfJwRc16Re5wfl4qqzJDJDDUZ7qYSTviNMQPyiVlgbjsnxj
         04tLXJmsvMAkduILnq3s7fvTYI8IrgZ/obHwZbhbFkjkUqfbaxtA6dsQRDuHcY8tEmO0
         zOIw==
X-Forwarded-Encrypted: i=1; AL+hErFBYlTZ0oaF+EjPX4ApIhc42B7677M1wxiOUnZQ4PRLMSZv8ZmRawoSo5BBDb97M71EHD/VPI+R3i6W@vger.kernel.org
X-Gm-Message-State: APuU4Z9mK0eqikIkICK/iNe/2OXH1HIi9MZs/zpUDBq5GZYWtnUlya8d
	1oViffxVqYfwKhMPi1Hf8A5WHk5NCbsB4KGvLAEK4uNfefDJfwRfIdPBhqrk2Hvzvqp0uq6V
X-Gm-Gg: AZFdTZfHVIfL+ZyfBsHRkbiICXi7uYg+2NDb0T0Td9fUcrU6FCUKiRzS04YktMmbHAP
	08StwqEZSZ+UoHAq+3KET/Hrq0sJYSD08XQhk8dUChqbtHEOIEEBhHg1ysU9UAOffKTt1YrtZoJ
	3k0CxTmf7bvAhgwQPW8ye+EaDDTMiujcVeI+X6UQy2lzIyIcG3rlyZ4vhmoR7aVrk1yN1O7Ys3K
	vWcLQsgRXDeoJMaPDNV+hjwuU2j4VOuetsquSczpaAp3kQHZ9ISRs77fn5ntx66mBmvciaNmApf
	l2MrYF4f2J1g4bVN1aMjXMcy177df+0a4r2JnrcJ0+FBKogxztFVsYhGtcdA8w/xdrw6RUPl2xa
	dlKztQ08ftuwgP5ssVjnt5rkBF9yN1ukg/8BRHLBPLlH/RIM9xPUJMqjNDWV0pcFZmZP09bjiE0
	kSpdZL1tctJhDPMgqycGfEBn7fsxmtN43f+u/9/Mod3ExrFZqbXROGFnwLeY+4fnKD3My+VvEnW
	VJJjHS9H/N8SXic8fqR1txhZ4SKeKxI2LLwOReObfIaeoQoiqqCfeCvHNozErTiY2s9KWPpVDMz
	5ILrUJxLAlu2ugzFX0d3nyvF8JaXbVqFf6XUfaP5
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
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
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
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

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody
