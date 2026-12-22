Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942912;
	b=WuC6NTvXTtJIYrE8hjlABSf9P4ukMrh5f1L3HTpoyLttPsIWtgTk5G989J+uzfxaWYJE
	 z+7MazLBWdNyxEUnnfA8zjUhbsfdcivxgTmfEO2ToGLNUDsY5b843X/s3HxEAMIMlnLrE
	 yHtMy+j50jLBF/fyybfbjq/ZLiSOa56UaCvDnU80WxlhDuWsQGP85ukc9CwmE7HAX/XV3
	 EhCtik9cedxa+dvcll+cjt+I2tWa9SqcvA2IqcWJaILj8Ro2cLA3h63gKoYSZMLoBJ2zx
	 5iukRaWREIZqjGwxe+3KKIwI+iIXn7A/HocMeTvZOMdjOhu/EGo+uRPOftypBnC/VKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
	b=pTW1bUFtgYAgXywAMkqW3w9kcinhKApAR9UGtrMGkpsCktZm8gt80l12aWJM+5eWJHRu
	 W+j7aV21ZNOYVoAUe3Ivx84d5BYt/hkX7CR7mJbTD5lhL4mjZdvxrhZh7Mx9/hAjw9mb+
	 kanBVQPbaTRr1VJk4HXUfNHHDQYe6kagjO1Fni7t+2kMTgH4LeJXj83GFyU92/PwJrmIu
	 os6/wWgkXe6rDmVANwVCM6ixRJVVTPDJEVs5VJOkAxIS7EtZSHtdU/zd0nUcb016ESOQm
	 OhB75+gXH/tyJiEDfSkjhh4+B6U6tbOS/LpozgfWIHd7Bh0tsDI8c3aYXrcXUXEyb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FF1606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BIto609747
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PlPoQK3/zZZqUZwDtuS/i10A
	Z8dIgTWa6HRLuCU+Cn8=; b=R5p13o46B4vna9JWvbs6z4HxvT8Py7fDr7a16AXR
	eBtOKLGovj3HTJjWfnDgnHHmf634vuzSel5K8IyMamncPJht+IVd6jGRVOnUNPhQ
	5T8lsK1ZZWBWjQvlJwE1RpMJSXz/7OUx7f8T435lsAWyVZwSHNnA5+xyF496AhJz
	rj1jEVSRX7tCCge40AN2zMiXEQkHI3mCEI2GRvMTLLU+IZIk6z02KcBpaDvT6h08
	jTYSAkm6YesubSoNomu5aMKnCYYmAyf9lVJxB465jTnYABXux662zCGg97GAWUAE
	hMA1GQVWmWbYUkVLrHm/Exhy0mZSOeyGiXFkLWeoLGTZAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t9myd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa9241cf0so451573eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942906; x=1798547706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=dbFOA6pQYQs7EkUkLzyNRy99419G1p832WTnWA29R2PHBv3SATlNjpqUjJh2c80WZi
         suSFgm2VcEgX8c2mOojbZGHthQb8Qvv/+Pe0Gm+R/AFSRe6FWVDtoPQqzMtxN5ytLV+l
         g19V6Lkl1t04zB0WS90r64JWUpMtSNwSMTu0V1pJm7RHbl6A2yoQNOoXYRIIWKTNj6H+
         HcQSqzWEKmhokuAirIdYn4u0avdymYVm/o9lHVkmqY26BCK9zPG2RAJ1Jyww48Eoh3zl
         Vss4V9qDMhPIy8mRN5OZgsFRuPVHj3NUlgxoKdbdoUVbHx4ELQr7gXNgmz/BFN3kPjzQ
         Y0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942906; x=1798547706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=mGgzQyLjp6u+OBHlm4xgzsThyVq6BFsO4wdGVa4mOx+iS/eQPUhJ0Xb25LhnrLVA1U
         EYn2lIPCogbFhnnKvu7FkbjTOUwabUrk4Z4fOgKvJVXZd77MyTA1PCnYnrmKTZLOiveD
         iZWAjTX5epL5g1YnHTGrVZqBXmSm84yjO1OV0RkKHaEJwdeQPn8+c/YY9xpqXc5aCikn
         ujtHbdnZJvE4ZoGDxxv9N+/IgZzRLcbyH8VLb0pmskrDO2CitEgS09RG9L8/7S0cHTPK
         I+keKuKC7Y6Cs4VQ3k2JEBdln9V/MfKvTLlXf296FSlJ4F52e+iBDV0+SGSqoLXVVavu
         lBaA==
X-Forwarded-Encrypted: i=1; AL+hErGCUFgOQqqHGOzMoSax6Pcn/O/qqGJHBAiN3soB6/72ksit0gUwsPlsiiUPgF46ch5pV/avqegWKFxb@vger.kernel.org
X-Gm-Message-State: AB4q+uEjhseK/VoEf8o7s9s+N4lNkf2xl8DMP44gw1T9Wbbw+sXXhwu9
	65O2TX2eI5fCWxtPitVzAaUHJGGN3xScR92kpeIkSr+eC1a/nmS+XwcvY8DbviURukYRNJFWOGq
	LtBIfKjH6AVSkV9Y9senXMHBMc0Hcl9KlReDjKg+mAJdWwQZFkHiv0mgVJzz97TCD
X-Gm-Gg: AZFdTZf8XRhkDWvHaBAKBi1gJbUuIP3E1jjbvfink5Fx3G35HcQWzdWXvKNK7hYVx+J
	najnOJZB0U9qvV/D38rDG9tWnUuQgkha0LIe+FYZRPDTxNfZrK7jkBZerChF6IErpUMsLwCvLrd
	j+V5ZnJetkeghtqAuzq2O/QiG9S8w9KShEfBRokRyJtYM95VpvQpEcAyEkWX2FhpDT90TYtSW7k
	BJYLK953Y632QL34Uj8WRCY4ouq7kyHiJUrP1koUz+wFr/yD1JpFOV/Qw+cewFrVb4FTxH6otii
	7g7bHfSBYIpy8EAR7bzFSBYGdLwNY2AzgU0jou1daBqbqxbm+WJQ443a3saatKOTgyDl8O+09hj
	alCcJbql9bOF4ksI5plwXWsrG0je4FxE0GJoO0IMF2Ee2htU20BeWGJR8Qoi2VNKWfQsuFjyzMF
	BAp6gjPvJTFiMLjGep0nDv91pllQ==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580237eec.2.1797942905564;
        Tue, 22 Dec 2026 04:35:05 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580155eec.2.1797942904910;
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm33149700eec.14.2026.12.22.04.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Date: Tue, 22 Dec 2026 20:34:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypubs34IxORgQzC@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a6e7a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Bd-a4zKhCxC42M69MgAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: jONJeAmu-6I4GiL5L1gzO5Azf7U_a8f6
X-Proofpoint-ORIG-GUID: jONJeAmu-6I4GiL5L1gzO5Azf7U_a8f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX2MF8aDLXGNys
 7EbzSRxyShvlh8QOGWd/4Pn7IkajD9ZWNKP0GLw4607xAd3GSDIspsrEjjzg/x5T57I5ct8Z1GC
 DTx/RMZQYZBFfMKH5pSfwUhPK04tHMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX/sQbqAHrrZry
 YOwtFbfE6GtAAD8ZW43quGAu7LQCQF0jEzuenZTYrdq8hXSxEvjTomAq1Ap8mlY7Zm5WXxJu6d5
 O4hRRlhjoxkISYG88mLtEgsJcrslPvPmqRyPy5ycnnO42lfrQllreLPArsvtKGE6K06q8Q3YMc5
 2WTxhwD4GA3L8hC/S8Cw7nomc7PHOlMuVat/QqEzYKh5OxK/zP98Bo8Vw0tMbCLYOQS+CicIjBF
 SA39OD0Mqc6f7C/F9cPba8sz/rYxmtxHf6BHEAvAlvywI4ReL9CEGtZZ9OWo07BxjJkn3bKr8mw
 Ng59TZoa1LrO7ZmSlVCZBGKnpxrEXKuBOfJ7m4oX8pFyfqEYwWZ3qRXB3uImOqHgL1sLp8hyA5z
 6FHEJwoAEhamJekZNCfWBi+iugZdyCdcUgSHOTR+Q3Ie87zSf0kvNJ10zG5UMfImBQLP9Kle9yu
 pA8L9XVzpfwUae3hfUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.
> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:

Before 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C"), the AQR113C reported no EEE abilities at all, so EEE was
never negotiated on nord-rrd. That commit makes it work, which is what
exposes the problem.

Shawn
