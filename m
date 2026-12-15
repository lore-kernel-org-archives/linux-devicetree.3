Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353779;
	b=tjVJcd1x6z9bkLyX+vpSUsWcwZ552J2Pg9FErh/MCrY+7mc865tceXaXd9cskHFCnhqM
	 6EniOIlyaEEq1RQDYr8m2bmUQdaqcl/9q/PS3MEfWBNBTKg1n8GnHt+Jw3tB6O1fxXd16
	 iJhbt8Z6AU3XCwxE1Kppjjj+9PNDQskv0XtPPOX4QMXPCcO4ixS3L5uXWhI0Jp6LBOh1J
	 Q0vakTCgwo5cjrovUllJ2bY71It2bGrFw68FQCUCPEcG5zUxl1d/uUKR5PMbHgqGNLYzc
	 rCEm3p4zMgfYcyOrpFGMernXTxOzAixUtIgl9J9UFLKqNx0WXKZ8jeeGisFYN0kKdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
	b=AAAz7o6Sr3mmbDqrHv9T6tkfC8+O2gmsbr4qbrhrqg4c2+4OkF835yOXVUjh8Y0YRQgO
	 TkYQ7+GTGBz5dPVZ9CK5DpAUkAwxCwRCZKPvh9SO9b0o6dsrcgT3Qa78jPPVk//vxWYQI
	 uAJyfUJnLtGTCQyMEIShNXy6UpQVkG7pNnx0l9RdS9eAfo8o3QlEMwxWg+bF7m8fbzv11
	 apyXyQ4EyoB22Gy749KSvQcr/Mx91ywQeE9WSGFtxcEB6JSwUyUoqdf388MOw6fJbBRJt
	 9kuA+qpupKMoci+BVa3DEywZfd/nyOKMGVH+Wxl5zt5OooXsPTpYr7zv/ElOPnDVwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XJ/9cehT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5DSd3RU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B177A606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B177A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJ/9cehT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5DSd3RU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UOc065276
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kG8Lpuu7aC1LbhTpySlZjdZ4
	P53GWxg3pbb1FpquZmI=; b=XJ/9cehTrbjIMx4bFl7G6jntIwh0pweH0cr6wwU1
	6465HVpKHXdYStSyVZjqqpX0ZoIEFzi+XItye7eLYlGWhRWdF9CIvzuK+JV/+niF
	nMbx5h2DAaExkF8l9CleU2K5Rk+UVVJj8Wy3jGT9gRLlbTujsSOh1F2AMJaRTw2J
	xsTuaOmxloPgjoVea6TPDLFmBEMUMdBJ/4OZ5rhX85zMtxWXgav7DGjJt7sWAu8l
	KJYgkSXEMM6NtGNF5lpX8OfGbGJGcKnnrHME804z5ajuSxDxV+9NIWeSmMVL67h8
	j4nH0PqXkMSv/qzaiIVshyIHse3+IWa7//KNFWzeaVs0DA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53dv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:56:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso155711137.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797353777; x=1797958577; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
        b=V5DSd3RU9D7LjkWYFkF+dwSyuRUTmUg5/BQqjiocLXXJ2g23un6KzkzaIlzv3+F6Ql
         yijbnsuhFRF6RG8huHZTceiEXfcxInpSQ+nCPW97+ytFzD7PHbVEX8dyVkqSiT+t15qr
         ougr0IFAVMm8GsnWPY4mBUoVw9JlOPqLtBUpueWN7uK8/BAZ+35KKK348ONVBe18/2r9
         G1f4Wg47DKFMv4cFQcSEjtc5DAhTu1Kflnp1MXRFTHLWsww4PDLFaxsof+CbhnjrRyai
         6IckEnswJtuL+uOpoN+X2eHXdsoLLQhgSB1FYOEuF7ScDRq7W9R5wp5e8HoCpDVZJzgv
         u4mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353777; x=1797958577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kG8Lpuu7aC1LbhTpySlZjdZ4P53GWxg3pbb1FpquZmI=;
        b=esBUr/hvgQfpNRR8KXEFb6uT4Maqp79biwH8Mqyf0kSMVl1OwhzRdPbcklFyVxWtCP
         IFM06zjnSYNFl+QUo/J1OGmu4NmmAkkxntYuituOBLLQSHumETzMu/uiweZXETyn7xEg
         LLiO74/gpxHgd43eh8/sO8tu9SNNB93nupLBCkru+77vTFquYJ0pAL08zV+SKBmuRiZs
         4A71UFpW+iiw3RCDN/obWZsULbH885TExDkvhya0PmMazIDxz2/raIt5oJhHGj63yOj0
         YHQBmE7Ft/sQCGjse6hDs6FAHyHdMWBC++iX/0LAS+4BOsapoBhiJMBCbzyCZO2BxeS1
         tcDg==
X-Gm-Message-State: AB4q+uGKDyl9NawUWxpQ2B89IcX6igRtM0pc7dYwc6VH2TCOGUfa5XCM
	QvJ3ApZ3vRH/sCKsT6a9ktjl1EhFymtI0sLC1btlbnwYeVpuNSb1SRqfwZe3JTkgSygOuUs0HKV
	GLXZIEXkxK7AutDVDjzM9v7609AYT8+7DaqpvrfNu6MXJ2Q//LkIPJz6RPBZ0/Ur9l8ibfC6R
X-Gm-Gg: AZFdTZcJPTxwiNrkCrfxnqxxXgP5Bq1jSnXoOzlPYvwtZ8x335FRkYwSSMkoJX1e/wk
	wZBSBdExdpS7h1Bk3MpGFzEW+xvnkWp2Z3h+vtQQnheqZ6p5gfbb8CwzV9+nkMsV6Pm/altWbRC
	ligz9Si1Ez3x40//mvbeQvL21QvMr80uemg2HYvHYWxCP/3HaosOqZPUOqv45551REe4VScK2oO
	PBt5FxkJc/efBIDWJzFtQpMKF+V4b908LAXeAxn3ZmtriYVGUhLSqqBM0Y7KGKyCMNRU/HZiUOK
	u/0FWD+F4xqpSgOAmIdJkpbceBWJ21Ah2PjCQyOfOen0KA3TYjdH2vAnlwif8tGW4v2fNUQcrBl
	a5f/pr+YIOTaZURzgsv/GJ3tssEzJkw84873yPnnxZyUCXHmV7fm3h0XsWNjfL10S40JVoeRJ5c
	Xdk+stIxv1g6pHYdU+kUKePCizwPRzljYH95vZXCC3/AH/tsG5pxuW0B8Q91vTnbWYHdM5fHUo
X-Received: by 2002:a05:6102:4421:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7dbbf2c77admr1217667137.8.1797353776710;
        Tue, 15 Dec 2026 08:56:16 -0800 (PST)
X-Received: by 2002:a05:6102:4421:b0:7db:1584:4987 with SMTP id ada2fe7eead31-7dbbf2c77admr1217639137.8.1797353776185;
        Tue, 15 Dec 2026 08:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a76sm599349e87.43.2026.12.15.08.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:56:15 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:11 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate
 defines
Message-ID: <z7vhzdf4enomk4v3gtdpopd7ni4bxayjxn6kvxof6phwnqctfy@e3agr2hni723>
References: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
 <sashiko-outbox-271023@kernel.org>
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
In-Reply-To: <sashiko-outbox-271023@kernel.org>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b217131 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=raaNJEsRUGMlEI5x2OMA:9 a=CjuIK1q_8ugA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfXzuiryyIA4mv7
 qMxL1tqEvOBAXvNOVFu1OEOk3BWij6JlAgQkVMisWMbYv+Gd8kgt+Hy3K4a519yKOJZTQtyF6/D
 TyMUGWWL3HuY6qcCq9UHPn0010Da2HWFKd6ELhiBSnxg6PJOzEZFMvDk8DXNZK5AqVP04Ptw5ya
 erVxEhwAZMwDVj7DNvBArtnFwtLWAO/I/M+5DO7DnoEAIcO6+BVzPww5Ob6p9fk4cbFHq+uoiBe
 wLwV1umUf3KHmrrUhWyn8KxRUDMFRw0+8dwBN56w8UJb1en+6KRnmQ8l4i7V2P/0FBZ32NVistK
 VLPHTdChR7iwIuCGmnIjdeBnaKgi5aqESNoId2cYyQECxzX7SxGMUQt+KcoMUqQ6LfIV43OEB4U
 tEv0+f4dfSus5rCbtBATxCbXx6CW1v2OT+4ItqXsGuD2v4N8segcCsUEMM6NhVVlpvi0yP8Scwl
 DdFgfigwi+PfYPMEYJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfXwumzL16WJjRE
 WLu9Yxrihcq2fMaYy45gCNVw1dT23REwCfubw0r60AqbT+4Qr/S3YodVrFKhMQ87KkxmYRTcUcz
 EHj8rZhi2gTCoXBS/8sD725MRT7SdVw=
X-Proofpoint-ORIG-GUID: qjCTZVFtx-DR1W8bWhcGEyVOrmaZUgaF
X-Proofpoint-GUID: qjCTZVFtx-DR1W8bWhcGEyVOrmaZUgaF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150067

On Tue, Dec 15, 2026 at 03:56:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: qcom,rpmhpd: deleting SM8250-SM8550 macros
>   breaks source ABI

There is no ABI change, these defines are legacy and they are not used
by any DT anymore. The existing DTs were converted to RPMHPD_* values.

> --

-- 
With best wishes
Dmitry
