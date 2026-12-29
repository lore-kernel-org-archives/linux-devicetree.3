Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525879;
	b=X467Ngn9StqGlA/b4SkJ/i1X7rsrInIwLnAzL/IFqqZVrd9SuVWcNus+7rfXg0HR8dig
	 BBrQtWiFKH3Ybe3FFBRjloNzlZx6RcVV4Ugnzyn5jgaKR783VcgnZ4j+SH5yX0mAdgq+1
	 ZaG1Rp4p8ZFxksJ7IveIM9GebuHcPx1Q/bYGKgVt7T5TCVErve3GZnml6wI5bHdeuHaDG
	 7Y/FXIXonLkT177MkklJKm/8o7A7TCIsK0pha2X3vBv7P6jcpP9l2vNPIL0Ox+UtxPd7R
	 +BV5d18Zqona1RKiuuuM7B+bEECk/m1rmOfiTMSLoKxZGOVaNBXltPPdPKXfdGqTTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
	b=q88WxUISNZApYHyI5fbHT5SvlzLbiZ/vlWXwc1w0zlTpqEzbCA37q/qLFwZm1HTo5wQy
	 /4FZ5j9WzYdpmiazrcqxgqktBUGyYli6ozcYb7IH4BvlAZKy6SxFx4dw0TVPq43gFKfsw
	 3ybu0QfhS/pgRzqBNwNtwXoAuJn+zfsi/AiI9ELKUnGONS81r8dUiyY2OTpjfsGfxgrDL
	 nH8iLefS7lrjraUVLmbRWvqcYcIQiJOYVGB4RwOauoikd88PZ3ijX6+JAmn4kFqk8QYom
	 O8o2Vxypuqa9Dlkk3Ae+BmhhPaE73MTwjSnkn4n5JXcC2ud3Dov0QK6wuYjIuvNM3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D922606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b6202bd026so1889748c88.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798525877; x=1799130677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=s0tywOeFgM4Y0tgM18FRH91P/AAzaPj3yD+WJMLfLvCcCWGvj9gn26O5+3rdkWJXg/
         7c1MMW2q+lY46SwOOPoNEWdH0l6RcJjTQ2UGhNw+FRtePKBB7WeWq54E4JDp+zNITPNv
         46ALP0KBmEC/Yn38TiNoEO/WFY+WAX9XzpMBDoflXBpPVuOYR/8MM3T+OmCv7t00m189
         Q/qbldCSDSgNGmfhHs1sjsJY4kY0gHlW6NT5Gb9LlzCZfdyGdNRdR7w5mh0y31uFklin
         /1to5NfphKbqfiMuIqi5mA1FgwwQvVKpic1ysxcwacIiaPvyhOvvXQ6ckMvgV6tQgo93
         pmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525877; x=1799130677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=hdrGEdXo/ZXRumV3v47mC3o8iC3/1wsQwoe/A6bChnOiCIDUsdl1D6O4j7jYExBQNG
         /uOVJVAFbuTcbtAjTQtQMO7JzwvolwJM0vqAnjWgIOSdcOIhlEo1qQc+4FC4w3L9d8H2
         JwYSx/2Y2GwWmzDUcuNZnTUIOlwtaUXd7HFf7RlRbJt+K0Z/uFCrXbqBosTZjVtZGLHv
         rpWvajSMuuzhEG+pjdKs74YoHtYVQqRsY+TDg8MEck2W/sSmbWJ9c49YqWkZXUO4uIIi
         c2tLhLOl/kP/4uDFUe/QMmZVl1SRgChntFSar2lKcRYbfGvWGS89YqKIcpmQgbN7v3Wl
         H5RQ==
X-Forwarded-Encrypted: i=1; AL+hErG3pU9O0imf58Oszlkh6vNhU9OIlwC9cBtFpNYMlMoP8Abj0tbAUTNo27QkIXuswMqv3/1UoQjBBAiO@vger.kernel.org
X-Gm-Message-State: AB4q+uFIZJbiqvmCWpZLlVthVsdCEUelhBWhNwwHW39ud+reX2UAMTYq
	NODf+142VfCHEIdMOmMbr9Njow3wHc6Z4fHLwJcv8ZWhQ8Y2EHQli3YtEFjjBiCm+pQ=
X-Gm-Gg: AZFdTZc8xLvu4ONhc2e1u3vYzjDX87QQ7jrPoQxnkc5u+1e0pnraOxsAzcizh66dLyI
	e6ST7Mbl0+/+zYa1Wiukh6wc2lc3rJFrt9pXHYVkSAS4vtTbQtoBTRgfJBc++bgZ73gNdC7VGhV
	2WqT1L3zwiBY6L+YPxv8tkqObZpK5JBeIZeNkaHSUapYXnIQY3+jbClJ2iU2pT+j+utMRKsG18Y
	r7oC/E2c1Dx4f1OkqzaNr5SIr9j9o4XqGd5FQAkPZjbVYI4E1BC7x6U8lHIiXm47+BGWJ5dtbtj
	c9Jd6R15MR8GmMd9D+PPyB9EGx0ClykuWjtXDqTm4lMgu3ZxqT4Lq56t39gorYwoRwaSjeuyGTB
	aVF3w3riaIDpT6iTV6Qg9R5NCPJKcAgIORS1Rf6W33Doyw9kKsDcsStIchf3sIk84ElrtDiQz3P
	ig1W0hhwJyBeaDZftrsD2P19ZbM91UktQAq0Lw+errYPlRK2cFPtidLYiTkCyslvswfIwZxPqgJ
	7aCafjXPhJ9CJstPeCTq4An5n4B5RwFnB4wavRasxuaGclHj8QS3pYfHCjXt9RQm6iCrsUZ29w8
	4ryG+xZq7o3fO5w5iBZScG4wPm0rCO0LoS1JMpKTJYUjjQ4RV8I=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr23436761c88.9.1798525877098;
        Mon, 28 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm86193535c88.9.2026.12.28.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:31:16 -0800 (PST)
Date: Tue, 29 Dec 2026 12:01:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
Message-ID: <azNTsR9OIGzzdR7I@vireshk-B250M-D3H>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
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
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>

On 23-12-26, 02:18, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>  1 file changed, 21 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
