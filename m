Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101679;
	b=wks2Tbo2xGyUwD9JWpuFffEAdnnO9zIAzYSR0zyVKp67qK1MuxAaycBFpOzbdLKTvmbj
	 oJ2HvRv+z62UL6Phgx6I8LR/oMGOLL3ik0NJNixlB820qG8aW18wbSqclN5MvYSwI4t7F
	 3LAgbJ93RxU7T0PQdYFItYZotqBiZ7utcwfLdOyYM2ydvortsTRxMAioKfv75Bb9k0QpN
	 JXoUFXT1mkg3j5CKn75fvm39jsbPmS0JtGp6Onzaib0YrUny4M4WZf/RObjMf8HVFfisS
	 inpT6eSEiAcIpSmXELLIc6PGdAVFeAXhzDSd4ZIICTNHwK9w+TNLfkDD6QzR1e7GIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
	b=lcmiotKguJyc28XfX+0DF7qiEDWtSbV3WqKgNNbfm4W5gU2Oswn3U9eIXYT0idBWq+9O
	 CPWRildIE9KkDCAqIiQtHaYlgiHkk4Vnswn1XJFLc2e12o+Wxad9hkr1hYrxgfG4Xarx5
	 0x8xMhZEEE75a7DUTF/eKvyT+zFjW+YsSsiCRy2io8evmsZzVvmOFRUoHIiC77fYQSHbY
	 tVGnT/x7TJgYg/1gfaHby7cS0IwiqcmQMaxJDW32ZlWupFQ5Bx9cfF9m5bql6KdChLHjr
	 bHu7LPu8N64vpuZUXWLn7mcg4OUd1MFUsT+X+7xKPpn+7YaKoh1y5DBgvc2XdVCxARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7019E606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7019E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1889727f8f.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101678; x=1798706478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=oLBuusWiG+ecRPZ+uKvj2VTCJkpnC3UJE0026uRg5f8VHc6Y6bF/1IDYH9j9aG25BK
         1wHbodTnX2tc0WEWkEyuv0e54JDkKMctqQXrysVLfr6PR2c3T82nEjz+I68gqYvG5Kao
         DMY3nGbTyOyriI8DIq5d2ZFWMr451OYlxEH5i5FaGppKCFpqZbYxz6HfiyiTDGX8miBu
         j8Dy0jU4lPh3SMuJ085Y+NHnJBt7llDnT2EQG5OkMsc29OUq227Yxn1L8NAWsDX9mZCf
         Av/+UVYo4dRWSFZw3lObWgLRPqIbletn6P256wPxlj/d6cFO9AhaI36FyzNWJvf0Rscl
         Sh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101678; x=1798706478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=knHyxbmKgaTJNrfW1HR/JyW50BGAbVg04GELaYL12bWnlbbm+xmBVVpwmnt5LL8BJh
         uCdAuZhjUW60vIhCQYHOlbzyqIknLd7k4R7mf/aUKfTUrPYxHUpHhVO+v1X52B/8D/AT
         DitSecm4kYLeA3fChAib/pVIbCgFIhgFK9JEqWI/HXQMb7VOncnLPeV0+3N1QjGDPXEv
         zRYuQ89hwVUKvOWTFd0WGOErPp3A32QfR6WZe+bcFd9KYWdBMhmfaq9urSdIRO7XQ4Ry
         NUwdeDl5Z33/ATCyoSswTVdpQDY4RPAtg+zua7vBkZ9LrdqQkKyKQiNQcNAU9GoxV0+p
         kfyg==
X-Forwarded-Encrypted: i=1; AL+hErG8k3LUj778ERo/Dwlp3wnKJSLqJ8KyMqokyCfUubdzhUd/0qnlkICuX7sxdNS+P4s7dV0N9Nbb+QWL@vger.kernel.org
X-Gm-Message-State: AB4q+uEWX2wEfyX+gvMZ2R8OWD/v3txT9kj0REH15jbQmpXqMhrH+ugN
	qLIS4ML95+kumOyvpfyA3pQuaS9ztaLnaXcFewhK2rhfuZrQ4NqlEnq3
X-Gm-Gg: AZFdTZfpmlThXv3jTfsDJCSwt2rdv/yJ1iZr/o5Sfh5txZXXQSFANCskZgTdNNyELqv
	r/8++KxnCFGEV2gpdRrdL7enZkWnM/bE9fhHtWKyFE+QBQzxIuLjpNlWiL0t7n/YbmGoaull8rL
	O8wk7lT49nGzz42O4P7zArXn5NsNJ6Ey+acWPBMpsyef/TwWqhMRaZ3yARsfYlM9xSm+9ZEiTpY
	FDWXgTsBbN9BPy/4U7+KZrGhV3RRIhP8SEMYK5qUVEwDNZ20Z+SFAqyAmqI+JPZiF+ZjXqgY6UO
	JGhvAfAPgemtSEnr/WXFP+KRydIYOuY/9OvgoFu7k+LqWORv3/q98gFYsiVQCPIAhNyVzb93PRL
	A+gQEbhIg8PTAe0/zHlhGv6Qa4eBAvIa81ioUt/vuXQPe+91NI24lwKU7+XAyLqPt7HNWd+lqRV
	uBzCLQ+wLyeYlQm82HrI9wGkzY3NMeFdEZ4ukSlWfR8ld0ZYJVi6V6+tUZRtSQ68Q+3kqy7f7Y4
	uua/nnv7PeWnYWF2s87/ymAmvzhX3plcs1mZFKQiwmW8kr85tjEc+PRkBRS8b7X710N7LmGdZKP
	GGxbmrMAzf5BddvF2jhgiHRU4swK9tX872nKJOTBThqPdJ/X6LN16mAXLrvv7x0kgJyuTN9L5ck
	oekGvYd2dnPxQHUAhcxk=
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr133082125e9.12.1798101677328;
        Thu, 24 Dec 2026 00:41:17 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm181640995e9.9.2026.12.24.00.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:41:16 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
Date: Thu, 24 Dec 2026 09:40:45 +0100
Message-ID: <20261224084045.1345-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261104234533.3044265-4-vz@kernel.org>
References: <20261104234533.3044265-4-vz@kernel.org>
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

On Thu, Nov 05, 2026 at 01:45:32AM +0200, Vladimir Zapolskiy wrote:
> +static const struct camss_subdev_resources csid_res_sm8350[] = {
> +	/* CSID0 */
> +	{
[...]
> +		.csid = {
> +			.hw_ops = &csid_ops_gen2,

When rebasing to linux-next, this table needs .csid.id = 0..4.
camss_init_subdevices() now passes csid_res[i].csid.id instead of the
array index, so without it all five CSIDs silently get id 0.

With that fixed, the series works with a real sensor: a Xiaomi Mi 11i
on next-20261215 captures 3280x2464 RAW10 from an IMX355, 4 lanes on
CSIPHY1, through CSID0 and VFE0 RDI0.  I had also added gcc_hf_axi to
the VFE clocks, so this does not tell whether a sensor needs it.

For the CSIPHY part, this is the SM8350 table I used with
phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
to post it, feel free to reuse it:
https://github.com/awoimbee/haydn-pma/blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2-phy-sm8350.patch

Arthur
