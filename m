Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605188;
	b=u8C1xsNoNUEOIdvinzFNo31EGPgUOnWCG2N8dfR/CZqJKZlhMtcDUbzVgk1PPiO4LsGI
	 iWS667V2QxtoACyTXLLk8yILT6E9A52a0WDBQTS3wFrLHLDpLvcjOqquAwbg+fK98XDOs
	 XpnUr9z0nfXpqI2iYq8A/w46Hmypz5jS2Srwg/+L84qRwN8wgRbyjvL2UUOiC9kWip9qp
	 6iAoUL/V2QVi3sw1K5M62HUCraBgZTnYPB20j8n5du5peCFaKOUG6bkC/N24g6zyJ8qyX
	 luUyESPEuFa3vUVzyktit3rvar0QEuAjAu5AUFKcRvKljL0sg7LrU/lbC3ybkyLIIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
	b=asA3HnipxlZ7rYPUF6DQYHZjamhkeZXeQLkRj+K3mfZkuYr5ETk6NmxmGf2psSYaCkW1
	 /bPlFQPPshk4bR7AYytW8e0WFuabIm211KTUOVYdUrKDUuOO+VHcXtk6YpYlQXtsi7voW
	 53BE2lGtteM+V8byq/+l5YBsfkIuseK1ZLSBJ4aFTu351Q9uOifBlV5GrEQfLZxDqUV7n
	 vL71oYRpJlEzts3grgdBqVHOC5OQLvE0kB6ip757pPf6/SHdBl9Ucgp2SkJo9AoXAazUi
	 vKMALLG373is505ZR7Y0GlruIHmY2uCqsEE4qLTvskEq6RgNVq+jU8eU7ZkwpGAQScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1332606A339
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1332606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbmX9873274
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:46:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=; b=HVkxQEXMJMadIM0W
	N5PUsnwZETiElkqcxU04yzAlvPH1n8qiZw29N2A3wPm70rseGWsq08g4qjMUxAM8
	CZ/ipgzBwAlDn9h0xdpZAQ3hrq1hOHZGJ6SHPhtz6tJ9nPOQYpPiTQC0KbSF0JgV
	dDAAz4FgkD8YE3r1erbYKqi3w4hhSBR/fBop42OBJL4H/CVQDx99m7I89/xtu3v+
	Em02PQj7mHBBIdbXlBmpt0BVkwPenQD8raFo/dDVA1bUcGTBkDi5oeOlAo1v+QTC
	lApPsl8CkIU4DbSxy5UcEu2S67QIHJkbXfIHSdBtbJ5ruqihHVeHbKO6t1XmYR4h
	D/D8mQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpaen9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:46:27 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so22289137.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797605185; x=1798209985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=gMe0+ylvxI2U6gN03MmS4WAkStfLbzC3pk/RxETQ6UvAB5Z0kmSJi82y0mmdlylBku
         gy+70348lRJRr8wvan3PqpSqJPuxj/XAPJdZn7HJ044XuOid+woukP7hjq5/d1qnzZOD
         lynoBmzeyCesCBM8GEx1EGlVGOE0VlXaMhmAeRjb/mOD+TlZcSP9591PJbwqevjCkeKc
         sDCamIFASxglYYGyB1iIzyR6soaTeyxMs5OQ5t1XIKDrM3jpPVyjp/8r4muciPo8u9k6
         09Y5NW/yIQ8yYA3/HoSlgT054CKJuptvYcwOldin7i4B9cJhW5rgfrMZFKJAvSQGf3C3
         jMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605185; x=1798209985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=26Nlk/L2MdQ11fUEnruJC2my8vE9uiZdD6WZUTzk4zG/jCzohZZuYlOGQlj9kxUUw3
         B8vCYooXj/IwwUnvjZ8lbM6INdiWVYiDPmgXopcqtAOzWIxlcN7SoI666ILr4wHNmsT+
         R8OhXyqPpDQ8I00FiCiUeVr+AU6viEPnhHiFWiNSFFSgfYqFH0JYjZtIsarmTQA/hw/H
         vzv/kJlbqRPY06d09IpdoF3vT8RWgSm3c/YkBLoCv/Gd2EzEhofU9AB9JVkyycWeTDig
         yMddd07IuVMuVeUcE62wiydSWNRZLMhhipMrj+X19+IrgA1OGBRW6MU3Q5dvVxBXTcc2
         wpCQ==
X-Forwarded-Encrypted: i=1; AL+hErF6xHjSyHnB+Du7xQWZ+QbqJEm9b1zOHP3WPUQiO9e8cC+FqxNj0j0Oq3vnf3Z2qWF7J+aoPdbQfnRA@vger.kernel.org
X-Gm-Message-State: AB4q+uEsedaeVk/L3ExV+eGiY/iA2RvGohLDQPdPkSJlvG2I1i2cZwqp
	iyQPdOuprN4yj3O0WrAgq0RsxvpJzm9lRtHGtQ6BiTU3Q2hi0ufzVY8+0mmn0hQn8Zjya7kBZna
	in5GpHzNYvYPPPN/zGScIw9mXh0ikqFkTIBEcgYTC9gPf2pxCbOPHtPL1gXcJgwse
X-Gm-Gg: AZFdTZc32S0zrYJEzX+/QlSAn0SXZp3mzldTIR7eNDyOLNbYXpvjIOkCr7n3U7XpGHa
	WzdiVo0kvOCLlLxI1UwV7L78V1e9PIQsGfSUQtWwJZIoQAmxKu5TsBQkBB6QHFo2pcctO3wJMxo
	Kh5haJb7zBx6GU/edI/m/Sa9iYY4lkX8AkyuWS5+vc4996/qv27dmt/fOfg9QwnpRfy7P1JyYle
	K90nwyDMbEE93VCM5kzVEqziVd0bfOru4llQn7oZ5dE1rS1LIVyAnH39wfLc4e1q654Bb3a8/Hh
	2REJDCNn98Z07gwXdSsXzm2oD0QSwsiocB8UM+4EhK/jEzKYYxidP4DPlWkt1AQa/V/6zQqZr8/
	HLk7FM+4uAWdMcek9P6RhyelEMugoM+84Ybs2Rxicobv34h0TDFyajju1BIiMAzY1bm3EpmYka6
	MijLe2XQ==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978840e0c.0.1797605185048;
        Fri, 18 Dec 2026 06:46:25 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978772e0c.0.1797605184513;
        Fri, 18 Dec 2026 06:46:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm271541466b.6.2026.12.18.06.46.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:46:23 -0800 (PST)
Message-ID: <060c55de-344f-4adf-b58a-67004f57e4fe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:46:18 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck
 <linux@roeck-us.net>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?UTF-8?Q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
 <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX4HXl/XTUo3eG
 PJnEiBucAYgDE/2ZVjrTXAgHjXoiGqRYdxAbv71fZKZqlGc5Qu3aI2oG3D0Nby2qvIa/JKue6ah
 dkSvybx0YITiwg2Vw2fTEGhjvWaTRdk=
X-Proofpoint-GUID: vmIBfiTE7vUXS0yOzAQLYfqmQUC-mPeU
X-Proofpoint-ORIG-GUID: vmIBfiTE7vUXS0yOzAQLYfqmQUC-mPeU
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254743 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Edih3973kiYwO-0ptdgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX1nHgD1JjRbmh
 C3A8FHVEh3YDqIq3fAptRCMJP2erwgwEdG9mzW5Wo0VGKYRO+5WHJdTfGKL/hqygiXyMnRFtA4a
 m5+GePcDTuqSRrVXCu3Eru9Tcqfj6/iV+6bxmevtGnPr8goNLz6xQ54Y9LrGKA8FWtQfIre0fDP
 iOJv/fZBsu0CKv1HEkyWyb95kECOxdtyiWF+eU2ryPB9WKo5xrpz7Qb2gOBcHN/zcJVeZvAhbfr
 cmvnaK+23V5lePB7zqTemZCMqX5l5S0Dswy8PxsPoxN7EfqLMVFIbeM+AI0AjvXHdK0yzN3c1ZT
 L29tlyCfpLstyu3hv0ahVoXhCnVv5dalPBHiJ9VW/ErDgNjUAmTdZnMuFnd2Xwk8qu9x8TmVfgA
 PZf8470CUEL9beOa5EpIZzKuRlv5P8y8KDrA6051WpwDiIYCNaWDjnc8mz4+OfQlqE1WEljuilu
 ztDV6kgOKQQv3kIhkyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180058

On 12/14/26 10:21 AM, Faruque Ansari wrote:
> The PSCRR NVMEM recorder needs a persistent storage cell to save the
> power state change reason before shutdown or reset. Without a described
> NVMEM cell, the recorder has no platform storage where it can preserve
> that reason for the next boot.
> 
> Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
> cell at offset 0x49. The recorder uses the lower six bits of this cell
> to persist the power state change reason across resets.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
