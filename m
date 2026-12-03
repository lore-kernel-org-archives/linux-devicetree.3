Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311874;
	b=A/FUXA9Lb+CfQoHSBQbe3zboVMB7otN/RFxSv4oXl0FZekmp3dYCEE+oiKMiWWhp8QMD
	 wxeJlYyWJfu22E84kOr7YvTDDxhCs5soJJXC9YiIotjXmyJRfEKZ6f/x4J240gmaHn6kw
	 XSaq1x913yn+gDNIehzJuHq/2uTajeeKiKeubK3qXGfTqs77kKlOwCPjkvpSVb5sj5Lh/
	 4OPD8bdbd6+tChHWFNCg0eRqDidmR/YIViCp/DYevKp3FWdtofX3CahSOiM1ycyArHhDL
	 39L2wg39/xQoPXEcjkMlNdnrU08g7mHkxBpUQif6Fjxu8cAlT4OfeWUevHi3TajeBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
	b=tQDVCVhjOm91k3phmBnka1nQfwD+HPjp8gvOkJB/X2GHi7xL2pKmEuNWxS24RYfjwtXW
	 gusuwn7sgk2FElAz05dQWk96eVSxjOW4cRKrQYG/IdFl+Kv1iS4WuQ7U+y3PfOkNjbSKe
	 tglfg5H7mwaYiJvrwY3qRL+InZoKJFQiGwOdR12y9nIr3V3IIpyskEdhbQDqpyXBB5pVp
	 iRXmTAgxZ+GPX+3Y9UevfFipuvMpuy56CgoZhMlg0suXQxWJ09Jb3mVeYJLvgukJoGHlu
	 ztzjI68iGcGgGYaV9cdJ1agpDhxrKTw2qPif+afZUeTiYiRGeO5orJXqBdJo+W9xAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D1606A6A6
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840D1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so9341923f8f.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311873; x=1796916673; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=V1XmNXRvQhc1+CHfkDvWqERnuA80YkigfP0l2xL58ifcBJ1alINtbvYNDA1E9oCmB2
         aD/183ZNRU8FftdgwKf5PDy5we/LVRbfcL9COz6Ys7I7RnHZJqltqiCLBhzvBrt2leXh
         MuIL/c4W2M75ujkVYsfJPFAQ+hY4ESWz/QuVRy2ljgxe3Un7P7N3Wc7cxyQT/Cnh2lAY
         VZ/Ti46tf70IlZ5q6UWg9/ecwhH4BVXjOVckLRRwtjuHc2aGrlZ18eYDAh/1pUe/rXya
         p7DoU19qNCjaL0pRnpD9rxAwCH6Mr3rGVPIiA6tYdCJLJZjBxGc7WQ874Bi6a2P8JwaQ
         gegQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311873; x=1796916673;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=m/2GPeGDTTAjdTv1Gvg/+1ReekcmOB8ZwojBvvc2Yym97/7kLVKiuTMKFK3wba+uk2
         DswnW0DIuLvCX4eKSB2anfg1fC5t1HLmq7vY6NcMZvH+dcG4cYtlzU0pCpxeZg5w7eLL
         UzOcC8/wn+1T0b8+EsitjV1ExG3SAzVK3vqODR8Cs2gJlTWnE2Mb2m9phBl1AbuUcEpE
         p1F5upYhE0MfYbbTc2oVSA0vGoJt2bTw0aZmpy5JgGaPbNapsIIZkeQzk3OJPMdSYBpH
         272HiF0SiVo/cSUAfbxVVvVE8ZMdsAxVpQ7VL1TQT/zvlKtBSvauiadAycfud+Dp31qb
         UpFQ==
X-Forwarded-Encrypted: i=1; AL+hErHqQIrGU1+aEnl+eXwgV1GQ1IsXVumHT3GxC7gIqvxV9626n5ALOr96Thg/glpmkdpHcsHcVvcIQEuN@vger.kernel.org
X-Gm-Message-State: APuU4Z9ORrpQkF346PrgEYNKA/YaLQalGIGgQ0T2lFaweOhrze8qXgs3
	QCMNTmRZfcf1tJTqK8mp0JrBuLX7Svsl3lutyghqq9ibSyAFStEAzGpdJIp0f9S55ok=
X-Gm-Gg: AZFdTZcsP9AQtjGm7rcvh5JzzDHM9SlCj5vMCRur5Vbo+AfU94ydQzE3P91qN6oiZ+v
	dCHo0KL2jXnd2GWBgL1ti6N/UkSZ+3H1wdgi7i2k4ab/WxUVmnf+3QytQrdm+OipIPaoSdCJ96h
	k70Mnj1OSKCuzysJkM6pRqPhbSGy54s/IesIZ1MzqieX4/g2rfvotuKtha1JlTj0C2VgDVYP7qN
	xx3UFYNl2vBLese8v1i4ZFw2PI0yCuRwRKOXnkq+2dAseW7VjuPnceUap9RHF9XhrBDheTHDvOd
	vMbQ+nRJVVDxkxhTtq9LkTSHwq4u4Y8T27NFkC7ktqdCpwC9SS7fMk84kTR2PAXk01xe4T3oYu7
	XvetzPU/5OWJlWYBQfJdKrLgimxy63PB0Ayg7vFocGWYCn2j2HYldnKpS5W0UoZbfJWGI5Zugtg
	+J5WiVemSeYO3+P4h5FhKGYzuB3XiEfndx+KRRkGTIBlp2G61Kttyl1mdjXXoYBbbKAAomZuejY
	K2nOjDWCJXkPg49kdmqeC9m4J+wznqXFaYgbtqGF7O9IH7NiXmfrf+Q38el0zP8KFKLlv+2Wg5h
	uML+2a8gVBlu58f4a35vEdehWMuy6+hwx6ZA4KYtvMBVok63
X-Received: by 2002:a05:6000:2406:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4afe519ced4mr83222362f8f.49.1796311872940;
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85991912f8f.2.2026.12.03.07.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.6102748928711133805.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9jcEggjr/MQk91nAXdJ9/3kwADof3BGwaI4IZFqxE4s=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VaxSj945S3UP2oK7GgrK0pafvrGRSel8LmfQySCn
 9ll6/F0lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLz7zEyLBPf/jRZ9edB1QXa
 +5ss7gjnOPfcXHWE9/jOvKqkyt/NQQz/3bTTr7LtuHRm75vKEmdtha0+4ZsTf298YXpiVkZhUMJ
 dXgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 76 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c..984f43f1c76c 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = ANACTRL_GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= c3_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */

Paraphrasing the flag doc. useless

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

