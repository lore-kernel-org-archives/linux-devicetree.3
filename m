Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874649;
	b=jiSbfPJzcPqaJM3Ck7DccXLhyMKMwCmbcl36plv137TYnjGy0vgKrz9KrqWQr+jLgsus
	 EgIeYyN0+9zIxkwH2S21uBLhBzztJ/y4hJki7WsEUp6QqzBknYtTeD2FdkCwP5xtE6Dy5
	 PiGC8vQFj0own0vuAGrGrLMQvxla5wtjCUwBTc3qvQ3zPIAdZmSfy2mLy6mNTkOQvwuOk
	 a+2xMzghcmapNViVAbBrcKneCXAzQ/sadkAlAMwU+LdaccPtbGXEaqKqHuuK/52hmHzdt
	 dp3ItZN3S3UDYImnBw0rWyko8mOOoyCUYEXn3NyYH8xamjpfnRBzAz48z0w2pZnZZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=leXF9DGB4PSWblQTaw2LIh3a1fKRbeIDc27uDUu3RHFfmv9aTgfZLLGL64F3+Nplm81K
	 LaC50VU0rCZYfHtbEu2l42EcsO+gJdrnoEP6t504FwqMgYFbJCWnklDvhfTcJ6o6KE+sW
	 9290fcOS7jQ7zhY4leZw6iNc11vZd7C52WJU76N/CDQ9gSJjS6xRoM55qPJwFJFncTGyQ
	 n4hSdkH4dTdM0pVyxciXgJF1RVoHBkXZNfHt0LDBDcZRrvDfvkiM5o6+EgFDfL/SlgVuL
	 Z2DJCDB7GrlD2OdhbnxBATCdURejr1Zk0Pfh4jdNueCiGku4YHo5hsqTG70uXsdzAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB226137B8D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB226137B8D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1320116f8f.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=p4XcKJWZqZkCEiKo7rjGARLhbgkiqSEIyUBn9m1d/GHfMCEvMtSAJ54B4MidFtbVML
         HmqJfbO+izyWI2qLbUV9pkHfPBSxeQE5kCkT7IRWwq/iJufvbmP54qvBDhI8J+1fdoQG
         9HVxVZzRdoGI50e54oMvYpHN8Rf132cenufhe5DBAp+DXWjxXIUm4P4u9ZaG5ZafzXIO
         GU38zx3BSF0iSSNutcqw9REOktD/uGTxttOYGwjBbGR266zFDO7spF3/XMNeXRPgIIjG
         8kpe7qEhkLl3IQFIp/xtC5WbKhjARWxOKLnvboXni86AYjIbF0x08S6Q9AROiVWlX3r3
         +lMA==
X-Forwarded-Encrypted: i=1; AL+hErHGoyGdOMmsJt5VuJuUfyiH24QQiIapDwZ1Jqw/PPFya8VzEqNeTVncQCsZWjhgNooDDLogybZYlNOS@vger.kernel.org
X-Gm-Message-State: AB4q+uHBFP/1hGQ6wO/lfrfbgnP7iW65gyAjLDf0l5sx+34pEmuv13HV
	34r/oA5tCqMsPBGzaqHzaIdfHMSqaseL/lPJB+bu+QvczuXcQsQNYxb8
X-Gm-Gg: AZFdTZfLxcfdK38zJopuf4i0vo4qKL0vJe6lAoCSkcq9uGFpgu7jGwFmUfOx57JkqmN
	IoVNMD6sauA8BQxQeEDtB3efp9U2tmsUur6bNeQeRuxDnVambzquN8FMPnWUBKcBNOFD9GORzMb
	JZY/gTYle1q4BA6mSgZTIm7sbnJ8i5x+1uwRUnUeHN7LnuEp+Ry4BP3zR2uQfZhVSV6XEDFl9/U
	Vsi3t6TO7ckYLem3ajqwN09MmnwhsnOj/luUlVEvCGrKIDJm23O9vxokUQPQh8H0n/jShlXRRug
	G5orJncUZ+8h/r26jGSi20R1yhU+tsC4sl617R+C1mL+TXAWan3pe4spTfHVdWLBlhn//m3Zgzo
	mul7Yi7hdRWyZvzGZeicxhh9wOvUQ3wjWiTg91HW/hxhMEBPpem1Juzsc7nZGb4KU81RCdcnUKV
	TbEJNe9bmu/monKddxzq9D9+srLMLYhxZgjgRfciNW44GWQBdQVcvTXPCMvQSeH1zSwm/wzo+Od
	qBsKhvl9Q37Fjyh+p/lxuLLFnym64hauNjr4kHmC0HlsLRaEBSC/z6Uue0/AwrLBOdibyS/A0IA
	PNI/QmKCfr7cjTE3e4vMab3kD+l2xSuCc8/DKV6ysSAq1IMR3FsmvUMHY174Ml4kMAp5tlupUBl
	QaWzPZE5+3Yr+2dwCku0cfgv1utm6/Psy/4Ijsut0aVHri+z/xGFJkYp5wN4MSyNPPoc=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
