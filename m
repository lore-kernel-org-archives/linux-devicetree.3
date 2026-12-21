Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=wQJJO59Y+YUOM5RLV0IXJv12Nj7Vy4fr9grBAoUbLofC4/MFZTJ6kqL06qYV0uDYRRfS
	 ptoJtZ8Il91b0f8GG9R3xb9Ncub9IRZdOwY6AWN3Xx1lGGzyO+6VQwTg1UkZEa/up5rNC
	 AKR/6SaGNnHEkMomPPdZw2o8SBwlFzxLxYCyBcXO3KrwIVLvRYbAwSmCX79JBusSIJdQI
	 3yJ+nzgwUoPR2S8ylWnflc72LeqxU+W6coddURnXMTDmVMgyKoyN6aVn65kPYgzSDW341
	 xwoF5sMRT2ICp99LdPhAvSuDlFQeTiQO8gH+IozpqEy+BJF1ddVGP1Z2M/P7PbFQw+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=n/1hR+EyyA/SogcfDMPyfuPx4dzYl0Q0eP+bu+GIpCFBbVSqVjAl9lAeG3XsmFUU+G2Z
	 LAjIzQW28caCMJyfjzeuUdXkD4UWuw4UcwaukC9xucgmZiO1orPdHX3u/xoWBihjcxx9T
	 b93GDpZDQvOd29Gch1yWMpx3TI7leUuqrup1e3/AV0kt+0TbKvgxtJGcjSBStyvCqoHjz
	 CykKA8fzZaHReA5HpO93QuZ1fIrRvnk5BMmjDQ5OIzc2rX/DWHNiB46PNtA/w6p86srMB
	 INGII6Ie6wdWd3T4GBYu24qnf6sXQOjN/BigeUtaTeWbYRWRt7sIdiw9J4iwpr5qTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C7606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286203eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=t8g+QsL2mpiR/tnFEZMRqNORGg8T1zgEkNX/HMgNXz3wLoamDh1c/l99TVOWiTMYoX
         jDsI0Tyc0+HsQ+yFB7CEWfl2hxqW+N5X3A0WEr55fcaQY3ru/uiOkMdW3dLjV5/extGR
         BGs5t2yBi1U/tTHnuR5QuUA2tZfzDHEYsg68FiYn+S9We+BYB8bkjpDLoIdRmy0Gh1iy
         uZN8kCIR0UxUgsfFGj69HiA5HJndmN3BZhz4LhyX7XLyvKBdJzmzUAVmlMlosZtG9MfX
         VKeIliPJ1uNbIyMpAYu7ASrYGmIi/yOSlhpBjaAqkc3gq1LTaG0e0peyFm6pLO0Iarrk
         jVSQ==
X-Forwarded-Encrypted: i=1; AL+hErFPqFKavXgrZK0jJ6VPN4w7AtymdbUlLjBKtfnTcDt00XtwkFFhD0QnGwDI3J1Nv8QNWFD5cGBLSvof@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfKJb48p1ISCJ7vSgxj6WVdVnnn+cIQftuab6AmTzNbKjD10C
	gvC1BkKpujuZLJ3z/tIDtFK28FkFvAt0gOhLZl9MafkIvSz/l+/FkcOsZk4R/7kJwkw=
X-Gm-Gg: AZFdTZf5LCioXeEu2d0eaZsSqiBl86PK8soFU0arN6gldsjzBR7iM3Xgft3CBZ6Hin4
	fLHeTpU6E4qiG+CbOaF91buCWCXg2ycZY5aL+S8Bs2+/vegbM/ABjN81xBQn7RdqyRBVcMgXmUd
	0afXfGKi/mZPhOTnNoN3GLa3Ln1qLUAYOg0yjBQiguuKhOwDmby7nuCzHFIaUJsF2lyXW04t11D
	Oahxw8QtBZbozQ6sEy/6IA4f/uyYZf9ma/1qGuzD8EMRhMA5enbDuUSRnqMjK+YKf+oTi/wfF2v
	mhKBxwHhNnob1qO2Yb5jNnImjVmOuYBRRE7NvRhASHRKQO58fGPAIqFse+GUOub2IUSPSLvNI4Y
	dgD0fAEl/gN56/+ZYlq8q1PwQKXBOz5Ol0215YMzDffNMEX+uivVo0PCICAKYoaYL1AyuuMH2do
	iN1Xr3DfJgtGAL54ZCDQEbYgib72V4CsnwdkDnChmA1FdPvBX/7edtn1FvzhZwNnd3IrfDCCWJy
	E2PAF/+lDSLUg70+Dn8eE1S8AP1vQiwCXzeS6zFN10TXXQVM4ky7wtZLxb7Mbx9kL/EE0FmPBoq
	cwh7Q1O+oUYCt4cFOU05VQZ1uS0MvbTGeByjup7/hY7wNX1G5L5k
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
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
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
