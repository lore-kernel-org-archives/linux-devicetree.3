Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=wPmqw2LRmtNfcY7ctZa1YWPEgFR8TuYuy+Gibsb6FVxRQh+IeE5ul42KSu2qGsKaaaDU
	 5XpcR+HQbBys9naBdEZ8nUoi27VAHQZRRqNsP+XHrjOqNZ2Y79tNQgzSLFt3fiNGg8FtE
	 ZXYOKA7GUbp8XwYdo6VRMwlu11gTQ0xM3oqndH8o+cXDR0i/XaC00NnZik6i0iboTe1Rx
	 M1vtkKcoXvs+l9tFurBFPtF6BxXEBmZ5q/OSI/KI6tVqnOejLLd3+OxpW9d6+n5Mb6Yz+
	 BJ5+u45++1zYIfwOz8orKecARX3y07nCjNe+DfQp4Y1HSrTjVoaCkcgYhzTTnpWL+xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=i0m1a7kLcn7+FcfllwwWtPk5Gk4bsN0/GC8JJ57pt18O2LNykX18txj7ydqonKvmL4ku
	 3SnKAnX+DxdojnUB9BmYVRFFMYVxIBTQwAPE2zsBV2gjAdZK7+WKcUDDjCTQpdiPy4aYg
	 3NeCSJED7BHDEIZQ/3m+UZBIptfT+k+mQ3dDHxZgfeCZloHwP/iG48aQmafQcHu0wSNy6
	 mJ39rxxPCxmZ9IWjIuTIwGI7hiGjaxU8c9nc4Zyr95w6tKJ9GVlkNEuV5ukxuByQX8v2x
	 9Wwx72ZtyERzTKWkDlp2ohfFcPidqtR5M9CN6+w8WEm72GzHEXOwsPSyoeCgW1/pDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC63B606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC63B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCUaGU2433872
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1csk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f033ea9894so222506e0c.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=PNqvyR3kXvpT69dBMVCYSBbNg7xMB/nzIXNUykPfX/Lg2uOYkHRmg1IVM530pWMHoj
         WSqpDLiao8cTanPvOpYmtrVqyn6pM3u5quHa30dJ1uo8ysnVqCq6koe1X3xfaW63wzyW
         3yASLzkruDpUd/+wFU5G0I+qxnUWJlSVDwSP48bGIcIp/fDdfhCjXMAKunxVe+axINuI
         tGPcOhZ3ERXcygzPjleTGMi33JmFvr+ZgMppxarHBAfzeOSNXp9XtK3TWeXvHeMmbXGV
         vdl3aGAVAYeiVd6bzpMRnDN7Kdhc5QWPeRi7Pg/m0xXyKz0s6SkwYm67mfVb4HNZgYyh
         IZCg==
X-Forwarded-Encrypted: i=1; AL+hErFh50UNl3y67cYzXdEkrng/Zzm+za/Qyc0o0xgmh3VmOC8+qZj0KKcK3Oh9/mFKQXKGG6s6Geifiqg3@vger.kernel.org
X-Gm-Message-State: AB4q+uGQRU/pTZBeHkLzVgENU3tqsnXp5+jVVQvJNzchmlpJmlaR3vND
	8GJPJcHPA7JnjHzb5BcV5azcfh+Sli48uAMkv3iGa3VH7EUBtrw/lH/cfhoBrxaLtP5XgKDMhOE
	klomUxetzI3ccuhmX+zcnfq/K2yNWLYevMJSiNkLsDipLw99joo/Q9c4mPmtaquqr
X-Gm-Gg: AZFdTZeE0i2lRT3kANkyn8LfJhBLehCRj2TyIPzidyR96A1cFlKbuTOrhYWtKkdV5To
	9Cw67WPA/ntnPV3UWG22xS/B8GLyvejPtYlA6wxYBsn2tHGnBE05TD0fbml/YLiIiPbdk85x5uj
	khMiy/33I8r7WnPwF80XKY65XZAjXQjob0ZREgpIjlyKBgPFqmXhsUBCQTFisOsJi4n4W7mGkLP
	tn9sGtmChTsIisuhv95JsO4Kv9bPftUOy++SPmCAm6WfpL/lnLvw0XEaD2Hi35DYLQN1wcKCtWv
	4qzPtNKSoeu3r7SbRURSZXl1/8o8Lkt36Q20slyLOGQFAQl8jlwbvQ+zqFXoGyaS4t3N5V/gSua
	hr6cCkXY8qV5hhGHiYhBl3oL0SkwMK5KsCacgGdXekkQjrW7LDjqbj7+kSoFE4pCIC0U3WEYbqg
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152259e0c.1.1797337944092;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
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
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX2f2kGwxJd5s2
 V8iZDS2HmNYD/m8nji9f44lGI5A431jnJqvv9w3s2bqp4ni3whWPHsH3pKTMZw9iztOHVEDtzFz
 NSdA8G0+lfZpei24DwyBxIubkSjYn5A=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: GXBsBLCp9fpqUffRCCp46rHfXFiIVK0_
X-Proofpoint-GUID: GXBsBLCp9fpqUffRCCp46rHfXFiIVK0_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzJOZh2ADK1BJ
 ywcPDgCa/vyLaTVO+rPt30/mKVE+241LE/wrIsbVRbVEzES+MSNYvAnLixPkLwlAgwVPX3IQFNk
 0t4q2kye95d5m+8Qosu6PZbDpIoaLb3TI3ncWe1PEH67SFJSTStLXO8sUK1QdKsHtVc9SKn2h+g
 04MczTRE9Al9nHeBYJqN3kOw1OHfmgyQPxc1beg3vOcdm3KyBLzAGBJKUd3XATb7BJDcpuFIfxD
 KM+MLkiJacpiw9O64AIy30VEdQJ6aW3Rc1PTiuzXgwbwBFkRTG5te4I9l9iTUZyhm6XaS7ZvwDy
 gzfEwI4Bp+bIr1/46hlLGq5jYK+ftl03H9AwtagX6c1Zi1wJzLUrIOm1PTieNnD4t5GjhvorxWN
 6rLnvmDyln7e3Bwxf5gYlJ7Y5LZ6yh1BSLTZdsllSG7uHNpXJSMRjRC4TbRRawLZuy8Xbr+Feol
 W/LK/MtgKYMj3CcurCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
