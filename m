Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=uNbvInpZo/9DF5InzTsTUGDgJZMQEZ9nIkmBj4sj3TxNXEPKTI+OxoJ0MuTzztPxcGYl
	 qbDXCEQIW2kZTEHoqGW05a2vJyXrZBrQ5fU+HzTsG1Hhnfr7wpxYxYbQKcK+GXy7Au7xM
	 jTX3+hL/i0RG3+p7Ve+om0xItRVxmsYqK0QS7ym7OP8iyQg7ro7g9E0Nt2G3eAoYfEXRf
	 xcSjnSl+7tQc9egM2XHxTcA3uPb0eZQso5169Y7ZxslLMB+EXje54ruiSimK/a2mEPlTB
	 pga8nI0MRBLmD+IHOgfc2PpZOlkWtVv6RmUaPNpNWS+5Ml1PjVftCN5xaTvKIX3ygoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=LbDG+DYlcLh5QwQlk9ClnWpDp7MHCsX3Mng6I2ZngBPqSAUYlerqPLtz9Rg+a/2Wdvzh
	 yUSm3ADn852MzQhouVUD663kiOcLqfY8Zs8HnGZ/CEBsoqp/445a8fMV4K4OKAMOQV8BW
	 Y8L46h852IVlAqhEHXOkM/N0aBS7EtERbVNFIGiP2+YFLOSmWy/OI2/ahGrZL15OUC97j
	 BU69pnTDBLhOT5kFgmDe2yQUwmMmWdY1m+uUlYSDvv+BIU6o7kPXrUyO5B5hjkCTLrC1p
	 eoMlPcWFhDSHeRssPi+79usQtmXrebyfhRodkhyprL0uChzf/UdNUyp8BUVmsWPX/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A3B606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A3B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8wFhs3215821
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucdp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so76466137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=27jkMbtnuPoSyF/dpOPuhfl6/kDR/4oyI4DlNhW4I92SS68OSvh8rwFsR+JO88OHL+
         63FXCdi8SZVkAgrXd/+qBSenaOtABSflv2bpF3fwESJZvRQCHB7xr3/m3+0MW5wWsUz5
         Wwg8rY1Ytzo1FPq2anGhXTZVT9RB6pp1XLh9G4jVR4nrZKW3AO7lRiG8MU/CE0V9ArNC
         aWQzBds7YdiLIDR/WkMbgJ4Ns99s8vrqLrnzKIAJ0htZ6fcOsXzsjpdeaOlVuI87QrsH
         dKSur07/YM+J1LuGabXo7a0G2yYwrK1VQvBYMTYNS/mPNvdrcj77U2tzq+4yhF++9quL
         ulLA==
X-Forwarded-Encrypted: i=1; AL+hErFt2cuR6q4uUQIjbDvPQxrD7sTVSAjzWA8IXAtu1+yRtNribfTPADUlKgi1vFVPva2KUOCoXFzfsgmr@vger.kernel.org
X-Gm-Message-State: AB4q+uHGzkMkU7y2WIUMuJ9lcKBBR+fDbxCczXw4TifETY46urQbIxtS
	dI6Q8exLB6zRO4arpUh4uLuDqX0y3Hkq83L1X2ehzGlOjVOHMwNstVjtOaRWh/bF2M/58QexBmf
	HgDTCUMj+lcETIsohb1vbXPdZxCH59iLaO/e7sPzXwZ1ySG2q/3FqI5aV83ygMdfk
X-Gm-Gg: AZFdTZcRLn1qEM8Np7SRT/sjReWRhHBeyFA5A/xDwG0uDMgchFAm1+ElNg6ZubZu0DS
	NUC+BpKiuDGHoGFCrlQWuLgpMB21WnDyIbuJ3IEu6NHA5ZU9oS2PCUdPH+ZF3orBr8EtuOAC1+M
	1H0/Rd6QL8fMhAhPCbIguNVES4Uaoa7fkw0QJwiVXtzEi2PiGrvlfpsbARUUGjrh1FXP/9GFQkM
	fL8ueyUOotSNC3uDtNQk5hRjyK8NRUU02DRtsrkaw7iR88qFT+kJhvchAYgVXN/f38GzjRu1Emc
	Yf+drGJX1GKGlyaypfgx7aMmn8Jw5UGtUpoZkqVpROQnQ9J6S1OqN8Few+5xW5wywvZ8VAx8jUS
	qp0FFGsQLzFLYVYfPtgzFtZoF6T2i4ZGaJTNLXouS4OAkwbigyfqdoTHVGPk1ykTmSSZByX8TFw
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454365137.34.1797337977801;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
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
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX20KIjew7zIpS
 EEqZc3szytyOTl/i3yldbY26RG3Ah/ptS4W6wvX4TY0+Sw2K/pmdobyXt84oLfWL3CQVBlah8Ih
 xtUhKLehEalyX06v1qXgH9nReBefn4I=
X-Proofpoint-ORIG-GUID: 648fKFBGklcQrqPwqPt4cQT5w9bve0Pk
X-Proofpoint-GUID: 648fKFBGklcQrqPwqPt4cQT5w9bve0Pk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX10RCvuJeG7X3
 BkIJcMZwNYjVjZ6mEmkCNFnqYojG7PE9nKGSkf/ICMlm60sA5RbQ4n2PC7kkQNRS8Lo/vwtMUtS
 x3sQdYx528rPUqM1iqxiUYzLnhsZQkNUdVyvHxn30Ia6kqYbDXl9AuGNtjtn0lhCTPOh7Yq0/9D
 dzrNJ17SWVRmhhSPgAubJZGdDwz27kFi4Uvzlkf9blDQO4oyYLkFIyZvctLJXAGCK0s+A/GqTOu
 kTNxePQIOl8Qjmd9slGwerS1PA5hGRoY+JmbZeXIBtrTIF1Y/GFQ9NAlbD9KU7i1pClLIBuqY+f
 y0lus+HCyWoXQipdTKgihwob/SsS/0oTv5DCXip+IO+lf4vGJYZRotqDP5T9O79XIlcaYvHQ6M0
 gYSor8dWC5teBJZd72l1lFopTbJZcBj9AuEXpOAWxV+WpwaZ40U+14Hm1yF6J+Kt3e3J1ZM7BSk
 Lzb5Ok3eNO1YJcjiHqg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
