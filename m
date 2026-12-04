Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346795;
	b=ZGjRkSTDXDY1SlLjo1TLkZZTW17JdmVsjxi+jUbjbrpYcSA4nJv484tQ3r9amHCRSaV7
	 VKFbgoREkher4PpbMvQLazcxaYWwt7mT3ZWeM3GzLEXnk/waX2nZvvGr7Iu/pfADwBbc+
	 KETVvj6t62YDlZurTRoQXDkRYd1haxCtFUsEh8N2cnCwM6lpQNrXXBdogtsMsuASFdyQ5
	 5EDuWNEkIzH6ryuwcfv7614NW63YqJFtNsJdJooo8Yl1sBoMC5F/p4IsN/RQ3vmfzWukU
	 3TObWwA0NGzxq2UhEUbzG3cjZjj2ppTvYa6FlXRcfPAgskXTfD9SowE7PcJ9wVpqlfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
	b=NC603KTvlUAMFhoqxRww1oSZxhK0pdpYO+r342kaiM0TUjJWBjUmbIZ6HFeiBG8SwPcJ
	 PLaeJA1aFQIej2xLxpS5qxdIWpbDwXEm7ewiTYDOYfCITF4tNOFkCgiLRh51c3eHPTQdl
	 zByWaK+Sa/gGWAHCZb8pa+cnS++J1xQEdRwGcUJ/zhZqVPx+16lTc5Tq9oZybMiFQ7yjG
	 58SlxXL8clluVLoghvss3dNpRZaWbuZzvpofgSbi0U7HEsol82gqSc4P6SZGKTAEwEHnp
	 rU1GsfwE51sL7YCovNNu4/8p87fMG+hx8vECO1tnTkQNyZqNEOux8T9gE0GoJkNbq5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=KSLCHZEu;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC9F606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=KSLCHZEu
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c511c0e2826so58036166b.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796346794; x=1796951594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=KSLCHZEuCBynq8oU+oAKoAViNjoWc8lp8w2voB00YnbKp3UcmOd6oRvQWNSGkfiXec
         QsYPfWSuL455MNdv0f1hq6tmWHZthnKS5ZyTuvxxp+AT/3cdQiqfJTVZ8tuK6XNLRE7U
         Kv4SjXlh12+LNuk4ZnPMsjLRRSRZfvdf/G8JZL2VOfGXG2lMDwaWsO/uUH5UyJyCAUsK
         NmzrnIYuslbaS+7y/o76fTLg6esAmBf7W/BKzfuFIhbIMLsU0GJiB6gHF08SEXxfMYo7
         /d6B1YHxRgSBFDp1uLtpdkT6rfKDUEgL/0voxymIrE4moF5xmmSRzgKaAkn0G4rQMRV2
         tfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346794; x=1796951594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=2Ba0jbTldG2/GtqZUK8mJhScFvvBfXMsL5fsNfvbx3lDp+mNY6mYIIREfqprucOSIC
         nDkHOTvErbH+pdY0i+1NO/0VfqrgIw+RyHESX7tjwdDpGrLiV9xOCCH6wCQ0AQRb4asP
         iztDnwIXcdFNhCg/BwBbRDBVPHxtw6BOkUBDl4B++H/qLZwSJCpHX6B3aGMIU9elFfc8
         PXMKJeTVLK9QeZ8NJZqY5P2T2X2Z2ndlZErcESHdYpVNUOgMkj3AsETldwF5yh48xPun
         g/a8PBf0iGh6B23YnTdw+1VyrQl+5Lf2dIg6nqZ04FAXoyhJiFLWikNtL9RzDiLPzi8q
         f6eg==
X-Gm-Message-State: APuU4Z/KGHcuzQuzJpI2W0KvPUJvQaR+pxeUrg1SauVTacoN2P3iFp60
	IMx7/APFq1Fx9Bl07Js9nj2PZLSVyWzgmLPNtAS4ujbO21vLa6hJ41HQqiH0280V2Q==
X-Gm-Gg: AZFdTZeRBGGnz6uKavqLsBWBuYgqVUx+kw9hzDP9vKWNHGKHu66C7wxhbuT0UmD7Iaz
	VPVNKpUGa+96wWt3Qt1/X91GdkJlLKAYn+U3bI+DjxTa/UD8NgUktPj863j7Z7jI9iWK9Y1rIGt
	1m85duxrnwzsM8pbReps1o32kaom/Tae3YfxQ/49k9BeXkuZ1j1PvyBJ7giZC3q07m6IiBFb9xn
	4gGvHXZJEgceti7xEemqh048ukNm16dfA7w0t9M0C6Ei3Fnn/0oX8T5+TH4g3HRys0j8mgLNh/w
	N4Ps/qppLDyXaPi45eZiGxyP3zqoqt2nQW4aGf4sskbHHfntI/vQudKpUUFqSM8d4j7mAw7RwbE
	06OwjWKm8hwCFMol9AbN4vHz0u1G7BJgYZjzsqrQkOnlXUzhpdRBlpsLZrbVfdS6M/iFPVjJphA
	YBXmZlVmiSd4L3J4+XR9OJgfq/wLU3l2yf1uX8fFPMKNNzp+U+uyMNnCVACQCe6Cene5i5BWUhw
	8hVD64jpQlpgNZdYvpfnBwo19ZZAISTzvMeccGl+kQBnMli7CbKfKJ7HnxCctNONKKsMRgkc4E9
	XlmeU3dz/5Dn0JSia1rZ7PzfItxbwv7u6JLQf58Ndm/PEZC5VQkFu7w9MjszBSZfqK37ETCGPqy
	FAvwX3YIG6u5+T98qR3KtAJuLH4XheTcjeY2EVKEmPFPd+mhxeSufGwmk8ZPvh956uXGKZKsbQG
	g=
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id a640c23a62f3a-c52624ab0d6mr19624766b.37.1796346793637;
        Thu, 03 Dec 2026 17:13:13 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:e97d:7def:c516:347a? (2a02-a466-4d7a-0-e97d-7def-c516-347a.fixed6.kpn.net. [2a02:a466:4d7a:0:e97d:7def:c516:347a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm45000066b.16.2026.12.03.17.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:13:12 -0800 (PST)
Message-ID: <fc865afc-8813-4127-a512-7f20d1b7ca23@pardini.net>
Date: Fri, 4 Dec 2026 02:13:10 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Zhangqun Ming <north_sea@qq.com>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
 <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 01/12/2026 15:11, Shawn Lin wrote:
>> +
>> +&sdmmc {
>> +    bus-width = <4>;
>> +    cap-sd-highspeed;
>> +    disable-wp;
>> +    max-frequency = <200000000>;
>> +    no-mmc;
>> +    no-sdio;
>> +    pinctrl-names = "default";
>> +    pinctrl-0 = <&sdmmc0_clk &sdmmc0_cmd &sdmmc0_det &sdmmc0_bus4>;
>> +    sd-uhs-sdr104;
>> +    vmmc-supply = <&vcc3v3_sd_s0>;
>> +    vqmmc-supply = <&vccio_sd_s0>;
>> +    status = "okay";
>> +};
> 
> Please change to use cd-gpios method for hot-plug support.

Hi Shawn,

Thanks for the review. I'll add

	cd-gpios = <&gpio0 RK_PA7 GPIO_ACTIVE_LOW>;

the same way as on the RK3576 EVB1 and the NanoPi R76S: sdmmc0_det
stays in pinctrl-0.

With this I've tested with the controller runtime-suspended (idle for
several minutes), card removal and insertion are both detected through
the GPIO interrupt, and the card comes up at UHS-I SDR104 (198 MHz)
with clean reads, also when reinserted after another idle period.

I'll send v2 with this change shortly.

Thanks,
Ricardo
