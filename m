Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=ELw/BZsvte1aOMQcFQOH3a6PwgOn58F7JamfuAPqEzoRXJbDVSL0HtTjImFftRRkZXwE
	 lD7FD5GIPJCP9612ZGwjX1Odfj1LLrq8iDFia9Fy2skFGTiw0hVlA/7nETXHLwNpRASfr
	 8+pkrcdfPdchde6sealFINh/exvgHcw9FRu3WZm1FraeogK7Ve+PwmiZzpsMRpua7d4It
	 XthGAlWh/0bT9JjFWXEPdlKMfZxM93XaC1YRpEdYlCHCrNs9i/o/qwEHUoT5UfOkUxK5K
	 AQGXUaYspyiBZXJ9S+S7uenzwnMN0VdA80VstZ4eUAIBA51G3++x1vCzm5/SmKst0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=aGAPGvLnQr40h0U6WXsTeCMn2k4jwTTKU/+5BKvysE9r/32fr37QxnthyzIau/Ivx3e4
	 P8dQqJShbEGUvqkGT3qRDtg3G5a4EkT8HhP7DCvBNdooC928twBfTAcKr8nCSZPaIRxZd
	 6qVdAKhTbx94k35a4gYdMvJIPBr3RB+zt/DcbPQQlLbFvBqt03XhXzNCX/D4LXsd2ChXQ
	 uleZZ3EswOCuwm/6sDExbIwN2lPi1PE4cHQ94iaT35Fqi9hxPUIvC8fp8Mxvr3N5jEfHp
	 jmB+Ll3ARgrqtQAnoJGYpns1GTWOnhPWWHlt7CUqtgWlvkLbsbyfSXmq2vOGoERZj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237F3606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso1123665e9.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=VWRdd7kWfsxSG7yYLKnqSzU8dp3dbSAw4oBRdlJdGEK/rEOKudiyx89ALDfAG0VTf5
         MW8Eb0X8byQdkrjuSeGWiOxqQZx7gOjgKWJHG60I/UE/sFjrIkkkzbS66BdYU8nDvUcR
         0mvQqNdwTzZPCD/tYC9KCH1/4NsXCcGTIrT/yQF6YaaqWtskHQvQHN86e8+Cj7Zl4tpP
         i+JWsc1mg4ZfTyL5I8+Gb/ryQG3MlBwpqfijF+qFD3wjM5GFM4QNoRqV+EYZurNc5Vr8
         VW401PTGIexQ/ysp0dLrSY2MQ5TpslhshdsSrBd7F3/54g0wqGjUv4clZGcKpF7zRJ45
         0VWw==
X-Forwarded-Encrypted: i=1; AL+hErHrpWIJK6xVS6ERq2SK9PXupqAHQtOa9odSGPKHPAVbbfuDt0ba6bhnKdgKvfhdcXDv2NBBHjJwiHGm@vger.kernel.org
X-Gm-Message-State: AB4q+uFmYV7p7d5hSmLQCgyMraXHu9yQq8iLiTYkl5WTtt7BC28HnvGW
	aie4ZmyvuKSTrv+pghPbapew8YIQAqI/FwwrIW7eHo95Y6NhfFwOj2u8
X-Gm-Gg: AZFdTZfdk8MOO3nVSmMqOv5EJRukdMCvQmNHsSdak4cmmGUxvKifhX4eQ/4tWad8t9z
	P215PlIcJI58WVoScojcgxZwZ3gwZpJbfy+IQDbaHs/+AKWvgUCLgUi87cXVbmASdjee4p/6E4L
	I7MqnV1pOAUCW9w8VrMnwWfAwv+EHo0ZeTk4GCtjCkN4pS5O7fB+X4NXce9AuJWvoCSDB4pesUH
	hvxa6KYQN6GmL6PItsW7Bn8cv5OTBzIYtXbJ3t093A6p2GWoQLdravxuvoNZN/3RSXIE5c0u0/S
	JskUkk7wvD9xg3z+wGIG7ufjLrFftzypneIz25NEnkJuO+i5+U13VS21/5EQoQT8Ib9ZHO5yT/Q
	ZBVlsTzDPB0Z6c7Y9fUKiD1d551Ru3W7VXDP5x2uQv53NvXjDZND3ISCbhj0gQ2InvNyr624rir
	GcGGPtA9iFvzfTCbJtSXU4NlriLHUDw8hxrJcYrjfa0FJxBDGaUrR/kuDDZqcN8xhQ9AyGtVYHx
	eYlI66KID+hCx53AgfgDGcd6JjrbLsD17XUouAN8cAcfYvGwl9Ua50aOF1IQYmnrnVVcFprCChx
	DDsYDYv+Q4g4fMMO1MaGiKKz/ii5zQwp4S534G5ebx2+nzv0S8txQbYrKKA0l54n3KAaEWMIdWM
	ckEZkUZRsp7EDKXxjdr3e4Cpa7Rz7HgMFLgc=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
