Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284111;
	b=tPlVgwbnOf8BQUV4fkbSZH5Ltt17LdxlmSTIrcUVYVuhuUUQPMVWHfZDpMObcaEvqKqc
	 M4yIaEOtQipn1DHDnloJDEZKpP7+rSpmFCdda+UtITdlqZBp50HSeGDqRiJAdN9ArYD61
	 mpne1syiHo7RDN47GBhwaF1h3/jVz8sB15thewtWQbQ+MqHnVo9v3ZRLirTSjvYZsGVii
	 G2kf7Uvp2T8NHSv9YMDORhzN+EWWDE3KfOeEFZFEChSWrosaFOAbqQkmm3pjavF4RVGno
	 0avO+kR0ZPBjf8CQw8P0pA+7SvM9u5D6tkE0VFQPIiyV+0aZ1niIW3Z+ledb0RInc4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
	b=cL2IxS/qNq9D4ZThLvs7cVeQyIqt8Ihn9ZaUSuLEs9h0jEl7wzk3LzSLxZsiAO58ZskC
	 QKLW4qv3zEltFQQ29Ifm6dDetdN0Mcvdk7jKEJ0Lkc6L8M8ws/pcrtIFAoVxtZMuG97XE
	 hwgk6WRdBwYu3WmJkpNSgGREWVAuX7cfbjC2LoaEk//62uCCC+wYqgSG2nxE9QD+jaZM8
	 xkAqtsdkpED+EdrsJLT0v3kz0YOK0HxwDIn9j4VSgbBHM39hHTys6JGF4i/xkLxNm+/3x
	 Njshq7utaKzMnaPEmiyF+HzL1LEmbVaJUhpMmW4CQBCLa4uo39aqq/ZRQdnsINem5xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6DF606A6AE
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6DF606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso964701fa.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284109; cv=none;
        d=google.com; s=arc-20260327;
        b=puUHXBBNObC9Ut4xm+8M2jimdvbBQ7A+955zFvXD/Gqg7+UtYdS1jiSwAg/eAA8Lef
         1ad8x1f9WECBBtc6DKpoJsdx1JcMIvNImpWreD8hpNhFA/Ci+BmcwVt7maMOFOg2p26H
         mgFgFj5MuinsoPK5yCFCgcnhEPYbtUjGguYxd27hOao0v2Y5Ao3vvVLVAwmhZjv8V7br
         T9s2sBoO4AAQSqn2fj8Af+LxdkjFwyLAUDnPK0WajK0Qfqb9erGy7ONZVvruj3CLK0PA
         fUsbFrXGAFCu70wf2OK/zmizH+UtrmhwiQHmSfCEuVd50tyrw38d3tgDbxDL6LVRwrrn
         e8HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        fh=u/UfA0hZdhbaj9TU+C81yFQdBYH78m5JEV2FhZqJg1g=;
        b=lpkqfeT7iMhE2nPm2ET4kGc7NGoSmB1XA5DGRbAoWZswXvR/Jreqkh9kP2MzvhRorL
         y1lLah9jiyli3tndNpIFMZWezMGmvG7LnRikXTWNg2CO9RSEIWpZVdo4+15kXV8Jvw/d
         No1gP9ZEkaFu874gRLSBInhlMhfYxsftOXAqU9SKgpnxSKvrpRvRE8lLKG499Bh4jTzC
         KGA1WNMvVY7qcXtXqi9CIlww1RBKdfIB+hwk4cE2aHz+fmsUCvHA+j5QC/E3y/RSVAFr
         JSof96hAmlxi1ZzuA7TRfmsMpVd5Q/kj+alRav/hnSuLE1uvEANP/siXbuqqNYX7fWuY
         07vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284109; x=1797888909; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=JvPJDFQWF3iqRks30N0mTJdqnt2cU/Vo2nJuHkbXeyg2BpzE16Ac5jxc2M+VhdcBIN
         i1C8IPVXLJv6RCinoGLgqHJ0KBGx3n9V2+jyTSyyp6xWedpPuon8GhKhiGnfVS6erdXC
         0+HCGO+30x5zETYXCEnhXHcNt9WoLwGeVgL4KDFihWsrCjSTmZJf5lAlkNU3xBUA8ypR
         2he5dUV8e0nqSzE79uk8KXHnZ4AcaMv6mGLUI4neGiy5YtQLwzAHww7FlpWOjNjuJOzh
         3gYpnnp6pHeuVtzV901PUKo5oHjCCbJ7O4KSPl2h0466iHDEcDM/8PUYcbGBB8Gz7T0z
         st1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284109; x=1797888909;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=sXbEcjIU0gCmU/wqlpfCxSyY8MT80vvbjeredvjnPqH3Nt2hSdkYrRszcp6IvtV/IG
         ThqBjDldJyY2Cy04lzEYJKQksnQxgSYgwEsKF1Afj9a6APyFmvzP9WCkPTN94lsr6Run
         VKZLLZmSWSLb39RCLC8g0+5sHsozWZL2P5HGsPtX5dfUL3KSyrr9AgStzaCkXZihrD1w
         iFXfjHL9qzQMfysij0rZXHJ9tA49qesNsn9icQBixFDYBhVjq1qZjR7mjK1LRR+seUrU
         CTem8MXLoThD8p7J5GuiUzL8AcG68CP6yNjQIom7p37fhzXtxBqX8R/KtA+tYb3YmYhL
         QFkQ==
X-Forwarded-Encrypted: i=1; AL+hErGoG7SAK2ayx/43mXzF3ZhZ+GiLs7z6RHUSmPSe1ZwEbz8QyYdJMPGSOlOY//fQZvu9v6aEOxQc4C50@vger.kernel.org
X-Gm-Message-State: AB4q+uFIVr+VbOAW7qCoa60ocFHGdxbaMwBSVM9VCgwMywpQpK071Dup
	k0g77ISE/JXsxu3I0QaBJD4aUVN3VPW/KDiOuy+fq1TSwLPWAF2dZhbKxhRGfPPIN7dKCqDezZQ
	TExglM1Z0BcsSeuK98jDsD86+3k9UvHE=
X-Gm-Gg: AZFdTZeiIg+QbwSS6qT+XqlIOz+yEY9Mu/Lbvi/zAOJLo+m9VKQQ3JQsG6eGh6YlZZp
	6islc8RNdOu/d/t0xd/FeKQ+jw79SUs0xGFg59dE7RBK+tyyKNcccU4QMN9gkE95tCHuQ2HFIUi
	h4us5j7o5+ljqDgIiqTLoB5leLdCSAehiQ1RgccU5YM4Tyq9/EhnC0URJ8O3vxUhOIF+A+EyNmI
	Kc/j/HseNrY90HUL23M6hOrMoBOrePyA1Fk1f8kDGq2VIzvQ7nsYAECKiOz2asm8Fop6O37cQMm
	bFcJ7hup/sXG7xUoAT8h2/38mvSjmDIr3Tn9i59qXt1mZZznxX/5p+cZCOoQ9pkbFElTUHjyUre
	f5Si6TAmwU92l6coBAhmJHr0hyjqkgYMHj8AqTMvc1TysCGK+9GpdwGGOpxFzXc/6Z1+89PYkp8
	FbFrTuMeDYYbN4ryqu5uydN8ZHCh6tqvETznhHPb0=
X-Received: by 2002:a05:651c:a334:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3b4c1ab98f3mr21024441fa.8.1797284108813; Mon, 14 Dec 2026
 13:35:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:08 -0500
In-Reply-To: <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com> <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 16:35:08 -0500
X-Gm-Features: Aa3M54p4-zmYIVXdAawFnigwYG4fD3oPzdKDMRUA172jyxgLo3PqSg0u2uXYOOY
Message-ID: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
> > +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> Does CCI require CAMNOC AXI clock on this target for any specific reason?
> > +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> > +				 <&camcc CAM_CC_CCI_0_CLK>;

Hi Vijay,

Unlike downstream (where a separate cam-cpas driver manages
TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
clocks during standalone I2C transfers (such as sensor probe while
qcom-camss is unbound or runtime-suspended). I followed the existing
3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.

That said, I noticed newer entries (sm8750, kaanapali, glymur) only
take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
let me know and I will gladly test dropping it on Surface Pro X SQ2.

Thanks,
Robert
