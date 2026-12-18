Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583218;
	b=jnEfl5aJOfBulBH2GvQqIskdytlf7/HxAf1wItMWRUGGzR4PwEKpOq5h63efEVw+LxPL
	 oujlCNG2vWLlI1SqDyNBTecB6/AjwS+T1hGmZDSAvRqSj1eEI8b5xXFbtlzI6atwVye/J
	 rqo0PjoeWAzed/jKs5UVPEJlV2JFRbz9b8kejTWy27cn1s+VWGkFlKhQAMrvWbCJLgwfG
	 AzQH8rnwVjTDCDR2Rs+wFvwwnMv3tnxPoIaOWaDclIxgLysKkZmThiHPuOn8yp8G9ldaE
	 AZVuc3wPpk0//pd8XbjCYXwSlZyMfb4Ng/55eygJN1f7tpzeWakOqiSBGkS7f3y4xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
	b=d4j8KT5CVtDBaQdKh5vUHEEoVxPj9a2Q2Dozh3QZvd50m5cefvmlyHp523x24fe/8aCG
	 CQDhfyFDF/WX+6vh8KhbjKTzhit543XiRahMZIiBwtzcL0lhTISuTs4iLKXI1GdjILRw4
	 /toi1ZYIFsLpMi1yKtETka9d3clso/BHicNH0PPE5EfAjDB571goYPblYiM6aSchy4jAs
	 EtYLLsUTafx038g0QzBqCE5Ij0T/EW4EBWjhJcKG7FVIMKStg58rTXpuVGdTe55ptozzi
	 NZOOw40GgGx25YxcMXeA8aVY9KLhrsf3SFdIFRk9oM6r1nZwvP91T3pBJEhMSfGv2oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DBF606A699
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34DBF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNjU2637390
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cA067+foT3nkR3qXghLwVZnR
	ywMN4yOtMp9bpHqg04w=; b=H0aAJa9mh7t+a5s9IShAv3+3f8AZuIboMnVSFsN4
	wJTVQMrRP5du8gXYAF81RfQD8VnL4ag0ghoHAaTTWnszfiHn3e975p5XzNw1j8JK
	VXcp3NYKkOu2Em/JlYkWzNNPzS9modDZhWv2iKOhKp/BSsZ9h38LhNGOEfGt+o/L
	LWMtc3YSEuWe9Z9mmVkuBZLwezxFpp3g7S48T7KdLCGtMH86Xu+qzQQGdZMuqsm+
	y1IfbmQXYx7LnCvn9zWQZJgDvd5i16oBDzHe4qlYaYi1W7ou4lt/Kfv2YheA+/wa
	dijZ0hUlsb4I8mzRHwBu2py3lHc0FyzV/JNp+3+dEjHJYw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882qaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so545227885a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583215; x=1798188015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=ZMLRHcHlAomeyieyB1/RDkwisYeqNQs5QwFDOpjNP6dO6UNUomJ8TX0MsOw9qBgGKJ
         RskG4OHR9drqZ2HAgccCiY+hq1heuDbfccMf/r7elRh6hcDii3cXih0vlWiC+HfYtaKH
         VM6v6Hy1pksu+Jm+8oIw+cHb4cz0toF9ImCR7qQ9h+scoa4CGH/l5s9b851SWHrDMU+V
         NYEd22w1Ltu3Nqpf9relsdE8NyfamdVmDlEEB5dfw+LaIULCXAFI7Rp63vOLbYuvOFaQ
         roK4OJX3KMp/p/Wrvo9Lz2JsrQtJ3fb9ZCuRkU23bRRRZ+8+F27GWczvgMfwtppMWXOw
         78lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583215; x=1798188015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=x+fF2e/tr00xEY1H3uo5YMtRgTa6ygVtAAuGb9Oy31JLTSi7eatg9fy2lqzZeYgmmX
         AHtY0/BsrlX2an5xnHMHv5SB+GEV/re3JpemVRWhRrB6VXSEx7bemF8UAaGA0mCkGEGP
         antRgLWtMHZvQpZskBKy5pWf8eA+dOTWnsW9df6TEhqX2o19DhCdxlGcw2K5vBX/6E1P
         RsXVn7bJUkYUsVTUPf1wNFMShywYNQJV18/MPQUyJcCOcc8IFV01ZnEpTEpJc9SzrCoE
         XB4z0OF/X/LL6i5+JB3KTe7wyBTgqc++POiAlHYWANHv4ubKtSoxokZc1U7DrmBQZ6HR
         18Pg==
X-Forwarded-Encrypted: i=1; AL+hErGNKZ0CGHjQnp7Yv+23E+o6yD172zPya7aMG2Y/ZdnKOoCZsidPEwk0zUWXFp+s7YSANSxy5fQM1/of@vger.kernel.org
X-Gm-Message-State: AB4q+uEqwo8l5P0iLkqxmB5cXjBVd/OgcxOFsGrmuPkWZICDWBQov+8S
	w8V34ljh1agkyesWa+KCTHVBa5oe1CQAxsRMw1hbola9ZyAlrjyolORrJiJ1u83wJnHp2RSuWRv
	JQch933+cVkeCZT8RbcnVHd77q3ikJBEHhlhxyXxm2zlNr7Ls4QY7tUG8NBB2eVwS
X-Gm-Gg: AZFdTZd9FosL3If33DEGRX4U43CbWUwpPGn0rbDw8bWWanlRpe8WfzIr6SmGZp/HqN2
	qfqCd5OgucgXzXlrN1qc+62AfuSOY7xN7od093z+3rcq5wkxQzjrslS/bGp/tB8K+CQvi7LP9+Z
	FeyOVLLy4rnnufraOKapLpJ+3/IkH2RhPCFTctzxm59oGET6XTTRgfbWQlasXfQ5+kQ1sXws5l/
	IElqB7b2dfxevhfP6cfTyNBCqovDd2DWewxnTkVpcwIm8qMXwbkN9QwoX/i9OeVnQjzLjgTDsfR
	ilg5AC6MdZlJ6EKZ9rE89GHe3PLJ3kdBvQOf73WtUsfmeruAUET2AXKN8myWjXOJ283a4oXh1Cs
	9wpSKXZeaVjkJ9Y7JrFoA33k6hlDQBjTg086Z7QUzBWrFyLycXiM9GByw/u9ZijTCoxTzcGii5D
	w=
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701592685a.22.1797583215292;
        Fri, 18 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701589985a.22.1797583214598;
        Fri, 18 Dec 2026 00:40:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225047205e9.9.2026.12.18.00.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:40:13 -0800 (PST)
Date: Fri, 18 Dec 2026 10:40:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Message-ID: <nn7xkl5q7eaxj7tk4q522cihnvnmiwjj3ow2ibtdjzvpc5xlmz@joqrodbmx5kp>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8v2RNc0OqMH2sAJS6mZVZAo5_0-VOemM
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24f170 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kOp5AsfOnlXlPjYRC6MA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXxYMSrXgs4kYj
 T4nCsQdmspVrza9vjSPCyUEKeOlWnQL9eZ7ioxbm5aN8dyaI1nxPCWpF93UIFfyyZaZZ6TbGz3F
 4igjUeQ+hdG6oSnOG0nFpkjHBCcIvSMV6GGoQOKGN18rIeWgMz6bfD6RA+rxPK9zLvcxn68u+vZ
 Gkjo4CVSy19TyBxR+we5hd+voNF0Zt2V1/Ex7MR4vdrOVQWtZGahSze+izuYamOLFanUfmdZAjn
 4+C/iwVspjuxePBxB2IH7m18ATEZmhUA2D8dZExCs26NSiOHMvdlM1qBfzaNeFTolGck9IKz+p8
 8uVzQ6StRw4nIRtDkTia8yzPaiAZLMzcO7QoYiZKRoTChzhmtF6Jt5BCbZWS1IVHV6q5932zlRu
 7xaT54vBZ+PgZIyItOPVAODuEg+Y9zW7hX5G7t2du/9l+zvOhV6bdls/sit7unYOBldUW/5J9pB
 0i++eqWUuHmYf6PdjpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXxxYHSxV0oeGP
 fH7SrXufccC+KFiyIycTLhKU8ZhdLj9I0FDZXlt74wyjQdUBCTVPOqXeagMo++HlFk2Odynpd9g
 cYIXRejfs3tTFoqAIIu0wxYiOuOipo8=
X-Proofpoint-GUID: 8v2RNc0OqMH2sAJS6mZVZAo5_0-VOemM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-17 16:52:45, Bartosz Golaszewski wrote:
> Add the driver for the South-East module of the Global Clock Controller
> on the Qualcomm Seca SoC. It is similar to the Nord one, but it has no
> QUPv3 wrappers and no I2C slave clocks and its PLL vote register is at a
> different offset.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
