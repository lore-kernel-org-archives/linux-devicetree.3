Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030895;
	b=yGZex6C85g9U+HJpK3kOGBS/nG3MIDIN4fkFDh4NUet7njJglAasyDZfZp8GR+aZi4eb
	 c0R7B7PiZVr9jx5gwlq8P9vV+t4YR6Paoo2Ng8MsNcjiKvi3tC0+wq3+Z+2erx3F0NivM
	 MHZqVhNh6lhTHPa6f5Qh2qBGHFsXNhGw/W4+8YBAJhIcnDquSwE1eAkfxBYmQFvxsOoh9
	 Lh9EdeF+l4vpFSudaJ05Ph8akmwrSEYnNSPc+L51mcUVjRzbTQwlv6LSJtz36Ztd+ddnI
	 hdcnJTkB2XvumHkdl9i5e0GKLIWkVWHomcd/Ai5XU4Im+0cw0dyvYVN7Ccs8D03hatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
	b=0WMvtEjVSnMhNKbl8L+lH/5eNzbhTxuR3Z5QuV49BaAcyzMboVBhP70qooRbAzDCBSy0
	 X+PQlUZ4HAi5uKfz/TNC0GgoAkKxNgexm3l2jEQRXhmzZcA+69XMlA2KjkfDGghFNbuOH
	 4uBSyPJMY6a33Jl2Oo0GkbfcinA4ksLCz1Woy1qL79Nx4j57pqlbZT7czQDVc/HJQ28PU
	 vTS2Tywfz+7Dc+VlM0Vt3RI06IP9d/CqowhFmfrZFozdJ4YwDquxaibkf/YN288nthsKh
	 kjdQjqDhiQZQc5XAIDSe/mcif3y6g7sR+X5iAPiQxijd6CrZ+Qdxl1qylDnGG2wBdSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E0D606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E0D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so272984466b.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030893; x=1798635693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=YV5T54pEPQCBDMOwYLNwbx8n5WQHCkRDiZY9/9XTEZFgXgZL0Ctlqe8QqFP1jJ4ciN
         r23acGuYUjJ5qdusFrbN4pOVETgriivM7e3ETsPSmhItCRevGRBHknfvEk4AB7XX2EPf
         yR+654BxBZTp1kFAvNCfmb+SQpiOAnylwYQqcfat5yvH00WR+w/99eHiY6qn+GbFeO7u
         ovlD8rjfgV9WIA4K7+EmGuXE6rLyghkMPmgusNJ+DyHDYIUbu6UOjM3ZFmdRXnJHtCbG
         is2WI6fuXUWIX8SNu7TmK4bPbQwGNi50rJrAGP/hOECeDXx/kWx4lYB6FT5Eo+1P8IzI
         4K3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030893; x=1798635693;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=lp5md7u/l+Lh1JibCiVW/XLiwBKUApCERHdG2olY7+LvgnGBEeC8JfS38e0QeZ3OHR
         XlCJ1DaAqJOKQysyGyRR4gO1HMwPuSXx7mIDTcWZavIHYm2Z/O7A801t+9REN41gLEPU
         1o5tHy9i038Y+ODaT1keVq4iGZRxzcEMPRz/pxFqfAjvoT1B/baEd3WIMhwSov/jwUhQ
         txrkgWlIgjVhjLBWq1wT82s/FaP/ADiINlz9yFPlrK3hHFsudyfo6QIk0fCRkJE/Ln3a
         /Uht3oVOwWp0C8LG5uQ7RsEAnecXVMwfMv5hyQjfhhee4U4t8Wtc2UzLWIaHrnIEsm5f
         5qLg==
X-Forwarded-Encrypted: i=1; AL+hErEZ+tCTwCAlm7XODnNdVpxlH3rLHeGZOHK+PSkvUzlN7VUHAMi/vLNsI2+6Nsef3MGzZeax5Cq498p+@vger.kernel.org
X-Gm-Message-State: AB4q+uFFXxgBvFwlt8BRVcyEB0F4QKybJaYliz2K+rM0zYDyIJlfvlHV
	o5dwgEtOo3oxypz3Bc89M3YTlwbn95igtxj5ZJtZZaoowaW+W9tNk9f4Y/rSERI0JmGM4nQHO6y
	SsDWzA5a2
X-Gm-Gg: AZFdTZf57jhQIXc91uaYSAuBiMhQZLb79UCck/D5VeOiTZfgK55W9IYPWVTmiCCtSc/
	en8A4TXk7GfFYtMKTZnJHNoYZKp/X0R1abAJAj1+SV80W361MpukfNM27UOfVIiepjYw+88W9tC
	MDgzzkDPJ45Z+iXXRdpQMnEqhy7h0qViOknGMqEgNX01Te0fw1os+bbFrwmvBXAzNAWGQG8SmXo
	zplmMTAkAUrQ9ukZkkx59Aasbv31rcoWN60aqqsGzKAv88q0Rve7FBQVNy8+GwqLMFwCd3BrnJw
	xHlz8gXCNh4d1apUDkkQT0iTSEJrYB8vixfP3BERxOGKeOgJU+nDtRYBaX48gAhDrGZYo5BXSlc
	nRfXgu8fzBhf143RL9b3uqMDi8zW8WMV8imZ484vP1glb2zJOcZnA3p2NTCFYVRSP8SPjes0lwm
	jJSSkwUXv0H2rXWXawt/Zn2n08vuXqGZBL4Oe7WFh0E3SulPKQs18H7ul/i/pR+Nh08x8d2vE6t
	TbWmEAaB8am/tMHd7PU4SYQhBL0/j4WXtl3f+EuOSjNN5jifaZSOvXfZGPEzGQ9OWzaQcBHsI/G
	a7/nzcwyBbxd8WMYJ9JzsUVqnmO/wqdrGitFPTS4zlk/EXbWRnCl+mBEzxEuDUG6OXdE5psRwf+
	+GK4v3DCZJg2J4c9FNTNiocMvK6PKfbJaVJ4zXpeWSm5ug9iB9qXIuvQufOGHCepskA0zK2Df3Z
	pl/tIsWDwnsPArFnoUOCVYl2p17cTBOq/BLNa3zE5iiWkb0O7vrZf8FUSfWAooQQGdsfbU2n8gH
	7qDpA3btAl7TnYGIlwsDRB7Vmaq0lx+hrNc16cWwrJ7lY6W3ecuU9oh6nRex1dm/MuC2EsJuc70
	57t36hrPnERK1SDP9E3BcSMSVv1r8c1OyA==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr402068966b.18.1798030893253;
        Wed, 23 Dec 2026 05:01:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm325443666b.27.2026.12.23.05.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:01:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Wed, 23 Dec 2026 14:01:31 +0100
Message-ID: <20261223130131.314891-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +	if (!segment->io_ptr)
> +		segment->io_ptr = ioremap_wc(segment->da, segment->size);
[ ... ]
> +	if (offset + size <= segment->size) {
> +		memcpy_fromio(dest, segment->io_ptr + offset, size);
> +	} else {
> +		iounmap(segment->io_ptr);
> +		segment->io_ptr = NULL;
> +	}

The remoteproc core never asks for more than the segment holds, so the
else branch does not run and every dump leaks one mapping per segment.
When ioremap_wc() fails, dest goes into the dump unwritten. Mapping
each chunk on its own fixes both, and io_ptr can go away:

	void __iomem *ptr = ioremap_wc(segment->da + offset, size);

	if (!ptr) {
		memset(dest, 0xff, size);
		return;
	}
	memcpy_fromio(dest, ptr, size);
	iounmap(ptr);

> +	const struct wcss_data *desc = of_device_get_match_data(&pdev->dev);

This is NULL for a device bound through driver_override whose node has
a firmware-name but none of the compatibles, and desc->ss_name then
oopses. Returning -EINVAL for !desc avoids that.

> +	ret = devm_rproc_add(&pdev->dev, rproc);
[ ... ]
> +	qcom_remove_ssr_subdev(rproc, &wcss->ssr_subdev);
> +	qcom_remove_glink_subdev(rproc, &wcss->glink_subdev);

rproc_del() runs from devres, after wcss_sec_remove() took both
subdevices off the list. Its shutdown then stops neither of them: the
glink edge stays registered and the SSR notifiers are not called.
rproc_add() here and rproc_del() as the first call in wcss_sec_remove()
fix it, as in qcom_q6v5_pas.c.

Julius
