Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=YmXMT/zv8XGjxO7sH0ccnldBwZgccV0jUraAzs983ga7NLuhVLaxRo5UiruStxuZ8pPo
	 /Wn/3eYHCniCJZtqmoIzppf/CTqXIt6scxEeZTsO/gFvGd5Wt56loxNmMnkmAAPqxTfbL
	 MR+QvmYo3bxxZ9S5oIM2ZRivrDnMy5p7obxi5S0y19FNRO4uLTr9dpem74QZhh4oHrcWn
	 T3h+n76AVCgjuZ3yxkORfn0ozz+irI617O/S6SvlZXdg+CFDR8AuVvdL5uHtdRa0byFnm
	 gG0OMARaQV0gayBQ2CN3/pMp8SsnK6sXvlo7DHjuQKQkCiFxzDdluNLlz8Py1OEPIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=PEzlCs/moM9AmkLDFtjKZbbQZoIBSbLIXmnm2GTf/1MVS7jN9cT85B0LIpXR3/3cc1Hi
	 I7OZffPGQQeeGpUKSPRZdl4fphOYldpbaaz29IqRE2QUNlkyfzOJRnaGbvPNN9jXr5XEA
	 f80T79B5Dhd1Kyeje+El5dKsBlubrkOzxsVFKTsAcsdP/MhmpL6w+8pUyDC/ZsPsKAJrB
	 Jr9OqJVz9Zq1eWrV2qU1bqU9oD52CeYUZvpN9JrTeSwm0SdutfJC4Hrci/p/RKUe4QLEx
	 m5YqP5ha6eRN9jecBH5gOXYqA2aG4kjzoKzD7PAXADGg13RrlzaqJSue90Xdpx7nnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2FB606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so8074454eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=KTcfm/tvyF2vo/xnegiJr9T9cAJF2bVPt9g2hhzPWilyeoI4YiqRberHrxVz7q/hFK
         VWDbieX0jbGc8HSg8rrWZYMFhslQgUzFsvarEZ039ZEjalDKLeGcub9FgMmpI5ej6JpT
         dE3WK0GHN+guWdzeW/DHhcsLw4kAJMw6UAPgiTka8N7hQ67odRtGtt0zS6+OGeDRv9o4
         zZSgVO36Jj5d9VDQ+3cTEVySoitqnmzx+iepNgc4XP+J1CJrkWcb/EKJcJaUh9odAuOc
         F7lal405LhC/LrcFMSSSzEstPWrGkQ8NWiUsc47/7eeLPeQ4M/f0a5I7rLBqFI3+Xc2Y
         YP6A==
X-Forwarded-Encrypted: i=1; AL+hErHRsSWFYwxedc1jDF/MTaHsUqN3FUx3QC1cFzQ1N2y2kJdN+g2u1DWFGsEdtURnrFs/py08R8pip4Zt@vger.kernel.org
X-Gm-Message-State: AB4q+uGQAClIAT+6M2dvNjlMM+Qt57T5qKKnxl9uU+QG+Di4lvJt03zz
	8msEpEFKwm99q3L3b2fkX5a9nWqVNurHzpbIe0GBL0K5kUALRO9SVpWyPJshEIAqwfU=
X-Gm-Gg: AZFdTZeuc4MEyMer8jvcUJ/jpnid2OGZDCD8+Q855kffmX0FeMsJjwXuKq3WAJLrhn0
	seD18Gr5EuKSoYB2gs7JwujRcDjMyz6VOFmChFNJ6UvYkPnRcaoUYu+/sGaJPzeXdgWi2l/vQg4
	FKi3lTuqMUksk1omP0b/JxctGjhOvI1CWi5ERlcf8vAFoZinzVn31YLR7Jwvormz7ZID85K7T1x
	lLkGSZuGHl8OzEgooPKQmDGb7iPblxnUGFYDz8zht/H3WVOMZPj9gWw0VQdVZvU+V5n7cDDu7y+
	r8f4r9zujpKIwo+sWrFTC16vjvQAtQVLkv/5PkK19oNnSFGaAht9JB7y5klJp9U/QbmSGkETTcJ
	Fn7rKXYkRsO4zs8A2d8iHVfkCA6lC6cCJGqj8a1uXRd3VWk1xJB8WaanWPhLtoMax9JWX6+nvBM
	T7bPEnUuRzXDtM/fybkM5TFuFqkt+muYt4uYj26P0Okybexk1eOsBn25Pf4tQSE/NuRthbw4a6B
	Qik8WFGb2b7ZrTqP5stG5SPZkaoTGP7Rlj9/e5j399ZlkWXYrtGg+B5RKAuhFuvLl0EidP6fbpJ
	2BGlFBu7BlfbVwljqEWoTYx99zY/PP2tk4+Rl2HNTbTvKtxbz/k=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
