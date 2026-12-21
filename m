Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828980;
	b=t0ZGd4pXpOAmmHU5rSDAJ0QZAoDriXoaJDUXDiiacNUY9ugE7r3Tvn3+oRzgd6TOmGd2
	 xHoX6epelYQYw+Fep7+jGwprblawNcH7rCU8Euhc8ZLyPpePAaUi3fNosSyqZq/vV06tY
	 VW0ghO92DW1t3UYTNHCpJrmQsuVs8m/dJ7YrMlBI/t8Ygum3Okw/YiG6xEvlE0WWItVfs
	 jQ/sm+j8rXkFb3E2X2fOfPRFDa1tZfoh3tXftplkAZvYF+fd2rU0WCa8wV0OclnxzMxaI
	 JlynIeQpRNdjI22/eBzQRoE2tUVxjuyqi8HvwV5GFD44Xw22k35lznjKiXN2LpXfO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=4j/OR3k8+EuSwk4heoEjSFwxYRrN+I+eSp7jvfOF8UT6kvsq/ry9qpmI62JhpoIo46GI
	 OEO/panguXHAJa5F36IGaKyPy2zsH4TOjvbk15bhaO0J56dC90CYU0dwrTApecRNYPdgj
	 GlNgJ39+byrQYeyk92FRuKJcXHFIoYp+PMn/8XOTQmxdyauLBv5lCw5qdXJkLO45Sr21K
	 naTk7hdDg1HjB1VczysBPFZf5Mnx0ZyMfhO6KtAHT7aYg5KGsB1bJSwyf1VxNNpf59AG8
	 gC/c7q/WyyasMH/tuDNekFfzDcn7Nj4cfG9+Q+Pdnmci3PiPnzbaO8N4uVmz/VXB4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12428606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12428606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1c00498b961so3975543c88.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=JweBMPL3EpQ+xkBwnDCwFJ32ZeeBGLL7VNURuMlnALPWAr/uFa/spNndUTmRuzXOKC
         7GLFgosqwmIWSJfy3BNsxN87MkuHQnIEfl6eUVJvPv49LGNN6SHcEHevHB+OQdYMF4iM
         /dO9fUHD1cFzfwfrSLTBY1SOu/SblQ3G3CF+79wrg9bpL7VZIJbPFbOHT8gKSdJjm54t
         +R4me4oMSEICJlF8iw1osmw1OASGzszpH4iFsbjS8C0rDuh/+Jbx8Gic5PQ4iYSD3q0P
         IGEkkxuxXW08EjJGUAEnFQO/N2MkJ/QqUDB4SmYPfVSMSGQnbTKmReWmEkdB8K/Clc8r
         asSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=YrrOiv2+Z/tHCUyErIuhgFPiA5j7ENMYZLJuypOdVYkpk8Gt8jihQwTji1jNDjxzU2
         lGeaa3+hlvMsp2cGm7UgsK1wA8huFfxa0GpAIBeBQLLHEziyvs441xJEULLbRt0ljXMc
         vPCLFVT/HIbVoFl2271PW27JlwNI82F81numUOsM7OIGL6ipXtyDwZqXH3MJtzF3+/7t
         17fm08D9TAGx5dL5/kw4ghx+/gDE1lnNrw2o6rYkAYOgf/IzV9Th41Fn+lE1BX2//HcA
         YIb3nUD76DLbanateJaMwuETl3aIQKjwuEOR2KJUx0QangO73xTYRFhCxF2oRQ7Np+jt
         6pZw==
X-Forwarded-Encrypted: i=1; AL+hErEnJHhIq4lFnDbdvoSbgbNUlH0AaLwYkDWSIX2HpcMGw7s5Yro04gInQT/Q+ZLxHzrXBi2uhI/gwDvZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG8p+HfiOh5kOBDjG4oO9P37CZMTvn4qIet3odOHN7qYNzOVBiv
	ypHVVD9gw24Y3dhve+hScyxQLYYzPIeHgN3JoIf7OEiCy7yqPDBYb8I190Eq8WUv9R4=
X-Gm-Gg: AZFdTZeqWc7fu69PnDfy/aYUjEDEoDtp+beqGJqDBgkDYzNJgKX1K0Z66rUA30rZSOH
	A5vQdC6Cszjor/kXBzTiKj3+frXYnuK/sGKr/vDb5dDhkfWfDZ6VbKdSmdEgoY8LB6GINYBwRwq
	aKWH1x1YdpJoTdCDN/PTe8CoMfvNNzHvu0b4M/+0xukE8EPK4zDKwkfUWBPCiQoLvcl1WmnpH8U
	ztG1D9zXzt7zpEOIZ81ffabWaROD+W+LqAA4x4lrqzoSk2Z64cqzmb8Neb6V8wHWYoH70mHNyre
	1rU7VRV8dcSRHPS5OzwgWFoawgf+vA9I2/hNSrKCg5J+EQa1ao5HqUv4pKOEfgv2irwjwVy6DGj
	SnwDk6KM3/VMMLw8dO0X9UpmE9WSXmuOtYzk4UmJbd1ihyCUEVCGPocD+2YZaMnqIfkuT1GrDR3
	F5CXsCHMRHz/iHoHHhIHilATPpnnMQ3xCjoiEFs18pfJUBjl/NvxEccG0m99k6rAwf1VVhMooDl
	QJkzT6htKu9yvPtGbpCJ/Fk0J3PvQ+YecYZblNTcn8hWufJTAb+DKbzX0d0zXKkGPx8QtP5YCT6
	58jOmThAocz44Gn4lbcC3/SPGgNxo1ULYt2ZyMlA6p8U4bMKcBo=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
