Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334913;
	b=5j4gAsIWod9iwRQ/RwWpZN00kM/dCSvqo2eAgayjsPWwIQjenL3WMYv/aAGwtlMeLiqw
	 ySkd6h2/JJXhtY8hm4Y52eZaXJrHykpCXLA4r8DWlwzgWQCl0wD4u+mtjZ+vvyvq2ilcO
	 VOwLx5mMUGiLItzxTKruTjwg8zYSqOvwHa/s1AMJnjp0o4pxQNyNYiIcfDahu3UMtDSDA
	 MEAWGcOFulo08xRRkc+rLa9ymYbODRtYc88OFfRQkTvJxmkdZ23pzRxa+XiLVS8gd4Z+N
	 iiB9h3CJ2TymOakIwagJT8o+KXdkYu5G3zZGnXHKPBWjRByX2lFuJbVbQkgvHNrSNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
	b=myquoRCvCDKAWOnHivUu+iSU2KWCDwPow14hBwUPk0IzSr5TAShdN/+A5dWPOs+ehMb/
	 T7pAyfAVyOPmmfLU9pGQbr0rLnc7jQGUAstV6WQO97sVcQy5R/0JVd6STr1Neaap96MQ9
	 aj+zk47QsecdEVSNh4ZvdNZ12Dh42Jm4NClBNJmsVaoSBGB9v+GkhwB5/3LOkAFBD67nD
	 ALMH2GwxWz5qmdr/WCDjg2/i6lRuYfqkN0QaiGTR6EDxJsCyU9d/BfVe/cqg8rHGKT/XZ
	 sEvK2QCU7fvHZsrDWDyBPrq+UT3T7TF9o/wbsk8ulBY23c/WYkTJeJSgfOc8A0X7Vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IItccnuC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eqRP4g/P";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C31B606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C31B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IItccnuC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqRP4g/P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8nhmU4125905
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HSvUep7S697O2MqgOcXF/akp
	mB/WnHYF6ZjjL6+C8IY=; b=IItccnuCUe/UHjO9mlTbiLjXGDVsQao+LtQIwbsY
	gVzCvpCijYb4QkmBf8jzq+fKW9b2LHKXz8/a/hUUrcE/LrQqMXnffMm1nMm89WxZ
	CzHPDMMlt7KbEDvdClQL4xmvwBRmaUNLbCXBW4S1fKKcqfF792xflG5/576frlZm
	qtuPj8lueHguROTY2uRvsW1TpaPFjdoHw3IQF+5Qvp2hkPyoIlNqqJjq6CfaBtbx
	PbEz/am1gP1OtZyni9z9LrP5XO6t80BwCbRFsR/vuCYTqzCEA2Rcn5VIbQHz4jyl
	l4chjjRFbCpwz0VabTMYUY9VNW2kEztEoPPqqMo/duqb1g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2ht3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so12296711cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334911; x=1797939711; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
        b=eqRP4g/P3ASDlaTKK2J1DI/tP24LTnvF8SEH64Lcywx2tZIJjV3857vZoyUruo/nQY
         SkhE7op8N3G5lYuxa825S2mFtmPsjRM9DQumnLOZ1EYdzMDD0Z2OoIYCU1ZHLJpUbpDK
         WtdHtrjktQM7I8fDx3Cvt4Hfra/MqkJ33uvlE9/2YbG/JhmipRdDX1CNJ01EGpm31qG5
         fsv4hq1/hAMEMveOnTLkIv8ZID5XZ+iQuh4onQuETRX6CZgofarb3AU4V8+68Dzmt0Es
         AaFbRYOXbOnYPEJ/2sLegNvz/5WLQ72PwetyBg5YDodHGxl7DGlgZaNk4zA3wT5dA8oC
         ZFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334911; x=1797939711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
        b=h3GYAxtBOeL1MOEmg5byOQwdeSio7B9om9FQ+V9tKJ/5r14YYhV0L9LYo52f28eoif
         r/K30Q8gERlZrsxPkIpMgwD6NRP5ZtbpSEtcuyfJC8Kv7tC94EOLujbqMRpKb84NijD6
         TJfExQo35V8eBCd9pBOioT/DnYWH5ZstXBJzjbwykB2cDfsjRkyFuXRRZZbqClX58zQS
         GMQ0BwQjFMhpwLBNfv5YRjE19PdChg8uaZpxnPIZA7xlVIDzgNXZCThfah6vVn+PmHBz
         I/q5ej0inPYrSBciqFzliUhMZ4r8WLxquzaVCtkGj5ahLspQdE3RQk+G2TGy8GKOy1E+
         BibQ==
X-Forwarded-Encrypted: i=1; AL+hErHN18H6eXyQInzzNL0vJOFexuLHTyaF365RJi3eq6n1A8n/mBK41LFIn9kAwnaxoc9W3tvELXHBpCcu@vger.kernel.org
X-Gm-Message-State: AB4q+uFYu3X+/eBPSlfjuLrHAlqxLZBO3QG2ivRWYUzcoOr/Gl57are7
	NN1kmFh0V0ANuwycrmi2TfGEbKFNhvwi/+39vBPxQ8thtaEKuc3aYsSXWy3agmqsxiIDTVlfwCd
	Y0OqBw5LODJhrS+wCOw5/dbpdDnNt9E9KLxC59ONNPLRo2TtoY1OD9nu8fOFErZJi
X-Gm-Gg: AZFdTZfLH3jhJTNmRM1lE0Rhj3qhESiOpxt4bVhDVrNDQvTpXqVnZSk8JrkkI3I4V15
	RObnR27ITbJLu75liqbSF3iQwZtMwyp3yAl1WIovfB1L9tGR5apeYK0uDymHAN9e+2s/MCt/LC5
	JR2ueXAmLd/F4I1gVWhgrAGo2JeMWIX4x3gOSO3Lv9KhdQ13P3zA+kftdLKX218yGYnkNRjHfQH
	QXBBmHTIXYRKnxWQ3KXyQ9Jdcf+d4YF9rxG/rLbi72YNtnoM2C982E1Xaz0KqfxJC9s637ubVt0
	gXZDFL1YqGolgXDWlgosWlAGK0ES+GujcrDTAq/Mhii5jte/R1o/sn8S9Q7koWl+dzVS1DjiYdh
	TsHnFUyHtghz1WZGYEx/dSzNNGPRSopFF1PEwX46PGkb4Wd4VBRMrfKkhd64FZRNKZd1YRtUx
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id d75a77b69052e-5602fdfd691mr35909291cf.4.1797334911157;
        Tue, 15 Dec 2026 03:41:51 -0800 (PST)
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id d75a77b69052e-5602fdfd691mr35908991cf.4.1797334910564;
        Tue, 15 Dec 2026 03:41:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2873750f8f.33.2026.12.15.03.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:41:49 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
Message-ID: <l3ig7ylw6wswudajg56ay24ifqyicakqnlytdiynm4opr3j6u5@pti7x6n7h5s3>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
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
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b212780 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3FShi0wLK-2EbuRtxGcA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: hZOyzzkB9RhK2iYV50q-qj6kMNvOar0o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX2TZod7P/3OzW
 j1BNN1pTQdHLIuzv1by5A/5m3wzIk/JUAAMmrzHFQUP9G7eo6Uc4qs2UIyI6dNkKG2HE1f1lmYo
 qo4/rXovgdDqyQGMpIJcwVM5dQX0jeve7iRRRNtpMqzwPWmw4vRJVPRtNoxAUqKUs+TgXBH/GN8
 K2ltHN+Yf8tc7vY5eYkF7jKlbtFQEwD0ACh5sTpIL6YYjELqlBKGlShDorXolCC3HAk9RU5lsw2
 4P1ab95ukybR5ZW50cwcYvSslxJqR3uomsTJKoI5pa7YaFshGHieDAV7H2JrX2NUod1c6A3uiXW
 E2QxYNExY7zQsSi8EP/8uXyyL8xwYPyBmtUyApvqmVe5gQfIhYg0X0sE9kEorj85tBcNQv8DphA
 C/S7Nsp3mxGUdprTS6KiGTHwEOTIAL1ALIjMiUAfTO5R0sYjYDfYMmbeMMMKvu9VTzFfg4AHfT3
 C3eD6Rv13euRiURsjFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXzPBY0uBNo4j7
 jVdlCvtv814QydrOBp5+1BxAM03Fxc94nLi96LC2IvLxCJfE+LEgORRjEzL6Bn5Bu+sXIePzM6z
 eCOzZumCLgl5fwX4wrSbpe9DT5LtbLQ=
X-Proofpoint-ORIG-GUID: hZOyzzkB9RhK2iYV50q-qj6kMNvOar0o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-14 20:07:23, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
