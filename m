Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251566;
	b=LccYuj9bOGk6VwoOhATnMzrlmqATtx4FNFwlpHggPf1MpHrV+I/f3OE2TjMBjFZf0k2N
	 G3nQ/6mdFjHVoVYbEBdZ0XQa36/koFKHsB+xP6Gafa9gRMrXmS8GD6cYNAMlPioi67LFp
	 +sEt3Ic1kwKkrnhHSYjz7iylOFELdRD/nOr/nTo7T5ef7QzpVvrVZbxpXTnYSRDLvINyL
	 ZKmJDjCbvMcJ5Ptuk4gPcHwEnC8fekmeV/Wd98Trppw1iARYYBAsvSM6kGI69GcTkAM44
	 pN4vMJnWsKFkhox2PtdlpI6nGJlZvCF5M4vHcPTYTtlPtndYw8pft+sUJR30fDrvDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
	b=T72HbTYbk8pR4CEVqrE2tscNWpPgXL5ennmItDtYRg1tyNT4n8K4nu2L8SfyM0p3L4zC
	 U+L2DHSP5NO4d5Z9xX1uKpiUe/8v3NQ3EDEst7Twp5zgXW0IEWvfFdBARDidbZHr96tN7
	 04AdgeI2IqiNR0PGAheIGwzgt6+SU9mYxJiku2Z7nIVFAuqjmLuJQ41aNHPamH3BZ4pm6
	 Gca2DRMiPJJG+6etirFjDiGqA9WquksGxaL9Fv4qIUmiEd1tVJO7FEJaRO4wxltrohRNM
	 G5wCWGE/xCMaPxHWmJkTYbldR5WO0ZTqVm5dARmz4wZMhiYdKXnaOmjXvH4Jqnd6ADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qEUba/Rl";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94FD606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEUba/Rl
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so8162793eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251565; x=1797856365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=qEUba/RljwTCMvGajGfcd8/obeYnihLVwl2ZqkNxCoUl4brx4h8sA8oYaOMQxf3+wT
         qTnC/J/B8y9PIs+Fy/n+Jz++PsIGg4xbJnSPKgFGEP5LhBbaqidGWhEaACnjzawvRcYE
         jyVpJr97JEu1VwTPjJh0geKB8Op2ocPwUTZCWAjHHgdBNpKAzEved/tRHlsexIu0Egr9
         0wm4TACSismfL5cujeH1mHWh2xs8pTaOmnEdn9P/7BkcxhRcatbo5n1PovlzeIpnJj1M
         NFhs3QoUUn3FJtZ00M2ppKihRCSnyZ4AQFxYryBQDWgaGcvKIMm85bZN+0fb4PRq1rqC
         QI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251565; x=1797856365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=bEmdBw8NWvUMz1llrvOVF1qEHhoVKkDopYZKJCVL8F0OgsJOJtMyC5CZgiRWJ4VsBq
         TFOQUdL7tm3GBGdCi7TdYh2S+pVw/zobse3RjE0H65raIJ0a8veV7ZfChrbD8Es11t6b
         oSoo1eVGkE6t+oPP9HjQLFoLS97H1N55sroVITG+UGc3IhASTyz3aPXBsyk27MRGy/Se
         7SW9NSoNJ9qAA7qp3jHKQzYiFrvPPRfzXzR9uh7A7MubFIL/7S6nAbHcGaGHw5ja7jVw
         wHm0EJ5hLvYFp0qTx6/80ZrHyaDF6R2j030tWq1k7e/hOSd8kTZQEx25tamaXs95NADL
         Wyrg==
X-Forwarded-Encrypted: i=1; AL+hErHdOvRCEYOwkJGwxtCa1gdIC13kOzjyGpUgKjX13JU9V97mmBXp1xpj2RwRVHqatZpAPl9ns0AzrIEi@vger.kernel.org
X-Gm-Message-State: APuU4Z+EIp3QuWBBwgkVzcdHCTC6D35mKDeisp/9dfc5JxOwSqBOkoUC
	pNUEycDWHHtTBq8DjhYULaVCTzsc7MreJr2UzrcKaXPir2SPbTxayB7n
X-Gm-Gg: AZFdTZf2jLWV+jPwlTKbyExb/w7w7/gB2xwOJw+gwWM6+wK5+B8ZPnv6NKNl+zh9E+C
	uywSQC84io7HN2U8QuHL2BCUvOwAemZMpTyqqhoHNcBlxeRP/5rH3MfXgLDVe/ydrqLJRn5Ipb8
	iDBcpkrH32PDRc2G9xBnCOl6AM9pICXdT3VhaT/WpjF7tPo5JGsGF0QHXLP9NzuK/6YKsYdpnXe
	ISkP0UM+rWZIwO4fACrG+HOgDSViaamEhKBuNv+Owf9+s3SJ4yI6f+3m60yAhsmzWwWQpkklOgR
	K4fD2twzqfF+rEhQ+NBsAjUaql7pL+fXcFZbo5Sx6+hu9OGfvJkfDv791F4Cfjx9nU7jQm987I9
	IXS0zNfHui4pdO9NZ3QC6mm0bRb75LhLMk1lg5Acy1QaT0EDBMoAsgSYWhdNfjvwGiKyyAIUgcS
	F5oh+wogFFodBm/B+/viOzKODWEvBWfJiQdJ7wETKDpx03aTiepfA+BE3Kjp7smrKkV1Y27SYCl
	4+BZ3Tlk9DBvwTUnA+OZC1+bTBNKAjhjYwIgM1KYYFUwz61pkJU46pAv7EA1+63DiSZRnABAJIr
	OVuiqaLdTJ90gzTYxatAhSn/m2BVJJJ6mrHhMqdiDHG3jiWmbIaWPa82W2iDRX54/aHBk0HiAoJ
	gMMKrMco/EhF1wBBO3VAF
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7280914eec.25.1797251564757;
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/11] accel/rocket: restore the NPU clock boot rate before powering the cores down
Date: Mon, 14 Dec 2026 12:32:27 +0000
Message-ID: <20261214123230.1896182-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-9-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-9-royalnet026@gmail.com>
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (report in reply to the cover): five governor cycles of raise,
drop and power-off with three processes, and rmmod at 800 MHz, all
ended on GPLL at 200 MHz with no reset. In those paths devfreq had
already brought the clock down before the last core suspended, so the
restore here found it at the boot rate; I couldn't make it do the
lowering itself. With another driver that didn't restore the rate, a
power-off at 400 MHz reset this board (in the cover reply). The
shutdown hook wasn't tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
