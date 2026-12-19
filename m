Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696378;
	b=BX6iqav59yC2Vv8BfJ5BcfweHzPPom23D1j2ZW5Wb00sywaUxBgycqshy74PnWVdbOYG
	 TS4z1/arBGwAw04/FRYN2mTPUhfjzvr3qDV18XyQ5/rSFm5Fzkk9Et8dEFhc5chtFtqHs
	 Yjohf+h11PxofU7fa/iQdp/Zxp/bC6KjXjStdwrGiba7ve0Gx9ERyLdgjVa8KIdPlznfr
	 gLjCjoTlcrhQ94TmL7xrUQyHTVVV8HlLSA/acHHX4yiq+FDu1sZydUisLEso7Z84/FTMc
	 Zh0yYQ9IQPpo/BdJ0QyDsPrMFwzoNPEuLNy+TWT0MkrMuPpLO1ZR4svt71nln9iSKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
	b=0nyj9a9bvzbjy7087w9f9aeXUJvdkxBegCgkVzW4y7OhaxIdAVCyGlHS3ScgmR8zT47O
	 Z3t/xDwrMtWzojISJ7F49c3M75tMAnYX8F5oe+a2vFzxewI5e58K0IfjcPdYgCBp/W1i/
	 fMogEZJGIFWZ8OzFaXS92LgtSjWs7AJh+iE5dDpyJGHAURA4UuDqLZgQh+V1F5isz/8SB
	 F8UnZ5Nu+l5KDiTx6pQjZJ7hYSFBb5YksiPowNnUfEaqTRyQsKW6ixy+0FI7DcR69sfj0
	 9CL+eSPGkG4nSDKCEWhWekSTi91zeb8x0B59T1acNe7i9lfM0/1rMwBuePzZUgEjChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107D6606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107D6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso4421033eec.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=vPPNnItvRoxp8l2ICYTvCms6jt6YOKpbUmleyCfyVK5YZ5OAf4sLAxrZBgMXHtVCtN
         5eD0MukHBCGUslD5uFiEuzvZU5+QVjg8jQcFExBoN+QGX/VSQmCSHN0S239+xeQaMzrX
         6mcD5fETp9DIGpkLbsFc6s8y1QpsNE2zINr1LSg2iGt4XhCE2DRrk1Rj4BnGxBeFyyFS
         gopjBc7tXwT7ew6J+zHgd4EtR7tesnWV1/i2iMjgdVtiIKRlwJkTe+CnFEfi7PZqwu3R
         uPha4/y/owIlN4+2IqFuuxRIRUE6Kp/v32AZei3U1oK7orMAwM+7J8WSl2gKnfvGqdhY
         QPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=ns8LH461DUwKyZzc6X/b4FeWH3LdPYY4/g3HDLV67FMrSzv5Wujzwdy1Bx16+9vBIf
         gJQLJwLdoxgKBS9qrd3a0Zy4laGTnlJpMs2NSsqW/ea6bmFdApPUWXHYLwoi0f0DjaIF
         rDj65R54hsiw0VcxytG7OoYinV/6BAD43Qa5g/hhX8ltzCFNhWjBvnQcfh/Xm15mXxXO
         KlRyqU5IrcvQXpSwtALNHxXbzp7OnX6F+Z5oA4Qvrn4FOq+XPod1BdL/ZH5Zy/pfr0vT
         1KJJnNIRnOmjVSr6rI/2fM4OaB6KmlmYr9q+VuUgo9sPG3EMRk8TtLlpH+TW8/nCFfBk
         IA4w==
X-Forwarded-Encrypted: i=1; AL+hErGD6r2nZC8vSFZTKGo7XQNfrWkPq97kS6Rj8zB4FWQxKsQR6ONtvwXTQDEcnoKRZ5qUX6aeu7A7y1Nn@vger.kernel.org
X-Gm-Message-State: AB4q+uGR4bSqs/kJPrWXXqIJ63T+Fb7b3vUqwthCzS57uen/LKH8zIRy
	5bApPqNGljAf/ElRaDbJmwBFBt2Xx4WONujl+m7j2rBU+UVUEBvJrOEMCPhh9Akn
X-Gm-Gg: AZFdTZddYK6Ripl7rUadcwq4TpCwU1VRVcXvYbIb21Gi4hQrpuV5050FA+g7URMGYW3
	DfvzelneS3sMTSy4Lh+9ziC9TzANbWoe2a6cte/vo+m7ODUC/JBR1pj/4CXT3FhWJCZlWgSxR9v
	zwCgGsti702kRJSFwddzTW3jDS9Z2ErlHOrNZZBPZqTqxiULnzCNglV/06ZnimTmByiAO+mu/HA
	NZ9BIK8mux7T9j0vJvNRIWgzfOIhiLfsqpGaXGfxQawRiln3KpqqAT1ZFW9Ox27+vwLQOAohV69
	mjvyG8rF2YZKq2L2+hZzGCbw4AoQMc625bqoxQalRTGlQtDM7H//T4XBkaOlOA8CFkWGazNOpln
	ytRAcirhmqcZd6605C4hLWu7Xj72wxqnt3+yhm+TyajEEXpaepEEWsHC0cOWeU5DVb8OKeCUM9g
	yiWBFYC5Z1UqiAlCK9WtKwkkpGm0IXuu+/Q/sY803To1lCNDHd9/yN4uLRvY+NHHQPzXoxAgWGr
	kfNbbjApfrO7liJslPn10PmA2lzDBhpGWMd40pax0KL/e+IDMe9I0DCuE/BZz265JHa02KZObQM
	hbTcfneDWcNLawHgp9e17Kcg/w/kiN2TzM7BFoNo8ikTnYqufYapO0APYj79RfIlQd7dQaXStp4
	FjTb+LUaCxRhrO9p9p1oH
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
