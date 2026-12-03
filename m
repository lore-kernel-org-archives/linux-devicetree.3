Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310005;
	b=3mZKK4sCMpOrKWnDxc4c9k5hWBhiwmjykke7bHNkKIJ4cg2hr0BcabVZkhJHEVCrJj6Q
	 JygScGFBg36rzB8Ig4ws+ghF8GJgUop4Zq8biTwJqGQfNKexb+EJTBH+rTMbgmOUXh7ME
	 67gAfcj6TzfVsn5LqyVeiHOkhToeaXg+CTvLzuEqNzHL8w2ZlOBt8YbJjB6pKO6vBADKa
	 uZlFhnkAHAdjlsItm/viLbtZ6ahm4vIUwQLUnYZZgZSO+ZHLHzUwKsW4EdT32JOSLF6u9
	 VWTjqvKUYkhBrGWRTM2aRBJw8970rsyvN0VlLTAkbFf+ssppVCV3GHE6Ng9sLfCTkxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
	b=Oc4wyNwUPL5mhNBoX/1nC8bZwWp1nBvTk3Q6YprpurT4Eabrg/8fk8BVqauQAZ42zSuh
	 O89nx/J6hUv0DFOZ3H6uCfoIBc2InB9d5Y54Xr6u6SNZBLjO8A61ix1Oj0yFriFnp9hmV
	 Jm8Ssfeygq/dNTaOude/MOoPsMvpPNTLapTNSRYw8h4bfXplJsyni0DQ7XD80XgP4O69n
	 aKjNwF1yBCO3mB3r869RTbfMXHO3VN2OnlRX5stc7uaRzhY3tjcwz4sQIU+oq4oQDA6sf
	 1MSQ2LBfFcecMgUxUKVJQcACQemzuDEsQr3U6kGUQ8EJjU7X9Jz5Z0IPN5uEkLDOSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bc4BZ+M6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01816070A80
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01816070A80
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bc4BZ+M6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12100439eec.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310004; x=1796914804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=Bc4BZ+M6G+1ViiMPVXTck/EqTUbKTmHfdxgfYVh+pS6LTGK1VwK9bM+aP6IRFSZsbQ
         X8lhRsu41D5aPcGh9I5fCqGxlrwkHC6sE9OHybFa+fiTErSLHbkkIqgS3c2yr4MQ6bQc
         P5hLOuS1mo4e3i2EPDuvNrG0Trfzs9Rc+t0+jbAtrmS2dzkheIAfR+9ERhfBpM5oi0fx
         oAiGpRyUc+2MfBt+ODslw7Eu1C+DXVb1AwrIkCzaqR80Q+ZnsZPcPki5yZ58v92xqSfe
         PJVFE+6+ldqms46yK58dFLjUS7AqqPgUqMZv2l/S9o1f8KOqCwvjA7ddzWR5FsPxx6Fb
         MHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310004; x=1796914804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=OBE6HVv9EHCa1yCFSv3ALN03Gcjeku+UENQieMjah5Fj3OhZSl64zc9M/i6/4eZSXS
         Gh6siu6ccDTYnBfG6E0bjtDXqLTXlj+EgKgL3CvXngOMHuZPLiQvlbF/78aH/z4I8Vdh
         ZyHsV4zNB80LtcK0yYqc4tAIazcnEdPMYkOudV80Jusn6ZtIuZytzYj0fyP5Q/LqmsLB
         /HGHRrLcHrjjD6eZqLSxBsf9b74wIbgGfcm8i+zGpJrY/ruj636amJgaOIevZjvJu2Wh
         8w2J1hiJoNStJgmB1rExbJypMRFhrhu3INdsyIgJDn6zX9lmW6D4/2qWVn0JN0Bl9N0I
         nX/A==
X-Forwarded-Encrypted: i=1; AL+hErEjjndJSw70fgW119fLwSYbHOoSy8PNUMMptZwLlPVA2hV4CR/KJPEmkkaEbj9NQLAlUPjVsD4D0m/o@vger.kernel.org
X-Gm-Message-State: APuU4Z+DoTRUenRWWJilOuwMDkmgGAZSx5jivi2oOJO8EsueI3/x62GH
	ceGZe32+FuksNM8mdubevuEkR9QLoXb9mZ4t9zC6Fs9HxXrhDPuXJEAgMOmWMoLr
X-Gm-Gg: AZFdTZdtgFYK+XqtDozRTBByfLgbFjO06vAdvzhHR3VY1j1AM8JDCP75fnpXIMnRc3+
	w+rF8hxzBhEtpbUq0tpaI2dCNaLRiJz6IyZ1VRxsm+qorBfAFulJ4xz13dDw6Fx9WeD2Y+sG215
	crvR2GMWUDXX4X+r7b3U/hoTn9drb+2Jzr2Hj9XLFAPve5zMXp9nD0GeFCNXB4TE7Y7hZYwZksj
	aU1L0po4iKK9LpVnO8UFPOpqR3jm+FBTqQsbaYZdoGol4gSYm+I4eWGeu8OtV3huVQssTVmxTNB
	lPp3bQBQwH+475L6bWsw9yHjAsxpXY281OPtvgTY9ieTXmfyqYAuDe55A3LeX5aFY7VxQqIVS9p
	CA7oBLWabg4Edzk5eNOiorD27CM+F1DfIZIFz5esbupBmnxsyeOiAsEcrZxoUqawmTHi/lvTwNS
	nKM/0/Q+YcRJ4yBTgTFLyG4xYjITYGrDTwH0bZ9g7M7SEytnHo9QVyOPAHZ6lvyplZnQoORDIAw
	UTCO6mLBK6o3I+NBo6OLlHmdBcRVI/4SLsacr7flMG+lv0aY7E/FoAJsWyAeADo9WXLlBUn4I2r
	+PGpXswISYjKZAA/WiDadswdSK7vybDC4nCJKV5NIU5mtjVb9wOTZdLgKo7+PNOMTbC2U+fAuJO
	i
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr38737520eec.14.1796310003692;
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm145568812eec.21.2026.12.03.07.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Simon Glass <sjg@chromium.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Thu,  3 Dec 2026 14:59:54 +0000
Message-ID: <20261203145959.700574-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260729133609.3465563-1-sjg@chromium.org>
References: <20260729133609.3465563-1-sjg@chromium.org>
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

Hi Simon,

Heiko took the clock patches from this series in August, and your
RV1106 pinctrl series is in too, but I couldn't find a v4 of the rest
(the GRF compatibles, the dtsi and the Mini B) or a reply to Jonas's
review of patch 4. Are you planning a v4?

I'd like to help get it in. I have a Luckfox Pico Plus (RV1103: the
Mini B's SoC and SPI NAND, plus Ethernet) running mainline 7.3.7, with
U-Boot from your U-Boot series, booting from the NAND. Its device tree
started from Ondrej Jirman's, so I can't offer a Tested-by for your
dtsi yet; booting the board on v3 is my next step.

One thing we hit that applies to your dtsi as well: the timer node
lists only PPIs 13 and 14. Without the virtual timer, a 32-bit kernel
not in hyp mode takes the physical counter (CNTPCT) for its
clocksource, while the vDSO reads the virtual one (CNTVCT), and the
boot firmware here leaves CNTVOFF nonzero: on our board user space's
clock ran about 146 s from the kernel's. Listing PPIs 11 and 10 as well,
as the other Cortex-A7 Rockchip SoCs do, fixed it.

If you don't have time for a v4, would you mind if I carried the
remaining patches on, keeping your authorship, with Jonas's review and
the timer addressed? Either way I'm happy to test and review.

Thanks,
Weihong
