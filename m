Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607459;
	b=cJwbOk19OqNRlTT+AoiOU/fhlEZF2o0voJGVtEfv3qMnwUxuR8SczWHPECjHnFiuZHPk
	 6pW3GxORNahbnZir45SOC5wk+eI0m/Y88bSJLo8QP06TJxIkVj1tsKWWDg20299oA3iNh
	 XnCUUR+TeMxx8/O0M2rTqY5GNJXajQKF9I/7V84wCzwW4Cc1e7D3oXLzxLFAFj5DALYbi
	 mWv+ZOp/g8DP+8eotWmPm5Bb4hocCuI4zC4iNNxXW3O4QJKG6mwSWBteTlfpkkdO0Ibyb
	 IhTicxm2rjJb6/JYPOSNWFuZI6NEDCnINND9nFPb2jSjg133WJzrDCjirX3DbrYuGBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
	b=Ds4OZCStfz6P+sPoO+w15XhQrv0AcETYXuE9lemVV87lhJBdfJHzcZLPNvKafsOMBAXj
	 n00NihUzELAWh6t+4jywogxPbr9hVH92NmUNPWkzNjqOUg1ia02OI0nBLd8CNB6WGt97o
	 vOKFci0kzS7z7d2tWMJkDuLDy/rQAQlqjjnuqEeVntvpigmoexCMw6qKBussw1P/w0j1U
	 TNJZFQQnLbPXJTrrPs43SjfwJR6EBebUkBLEqvImDnl9IQJWWL/l/DenWaG9s+eZIVHax
	 qBIiubEypHuz11M7sOGFJJNZK1I0FGVJCwZ26I0sufRXi5qS7iYy/xt1VgRxM1ZyiCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hiiTZXYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKmdzt3W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459DF606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459DF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hiiTZXYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKmdzt3W
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbZVk1617905
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:10:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hyOaW6aafvnZemf6NbpwE1M/
	HXhfJY0p8AVfsCGnAI8=; b=hiiTZXYVotm73r1vlGVyxBLQKyavgWiqMRL5WhWi
	Rkq7YC2YsNUx+0ExbsrI6KZM/WXMLfW/iyYo1W0HCoyYtfgfyNts8Rn8YB/puFav
	OVT8Go94n4wVlOmWLdKd+diyjiyQuVs7J+ceE1mOUkN8xB96nZ9Frhwa47YBDzMP
	tdN8se3hHsnmZPzjsvVgjs2QYuEXt2Sz8Sd7GgZ+sY8HcDal9oxp6mbu7J+t+V0D
	s368m53J0ak0N9dg74RjchZkqiuJX3xdXo3c7Lvzc3NGbdgjXel9sO+fRmJyWMTx
	gEjZj5eZlMZTLLBeLH7VXnP85iW300Grh0AVdMINB9ai9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xa9gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:10:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so6054428a91.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 21:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798607456; x=1799212256; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
        b=DKmdzt3W3bKXfZAh0pX73YDqj6dsIi87uuTNU3AFLCxiY1h22cDTQzMVayB425mcGc
         ewhO9Ir/HnqXDEBA48nCxgernqhEV4fWYo1Y4mAUnta1Y4VzlnZDmaWIe3kRX7P9pYk5
         Eg+6QCA6HIqX4/KzW8z9VhXPZxMAf7Tp/SmnBHAyi5ZiAjX+UdLSQST2maZTUc7pYWDz
         WXVh67Ew5aW8g3qxm+vU/lX/aQnLTFB3hPDmTiYHSMErb6qN2fpo7swza5gGRtlCOTDz
         l1XS0V1EBd2ftDSzt+/VJGFN+E+MCR88JsurhgGzyTYpqQNdCSuGhKsCeCYlO1JLEPij
         Yd9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607456; x=1799212256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
        b=N3/NDcaOHvNRr1tsLb3fEuKEJb+/iuwcxAW+8zgVRCf6iRSiR0Ancj6w2t22HMh7p3
         pka/2fTZh+sei+cMZvSpLJ53t4ghdB0U16Z2mV5X2ZjpgP2HEVwJWXkMXGTLDTboYOU0
         ab5FDzNJ7xIEwzlG046qsls4qU9hCY8JAl090RP2zccw/7HKUHnYvWoR4jDoZuvV+icD
         SAZji/H79aRMd826clIEh37M6RIMjkdaxZUSazEFmsumqzYwmZaMhi2ahYdNcEasqsUX
         +KLJsMkSLbrJQ1+Vjn4YAZdjJDZAEsOJ65ddc6ef1wal3lRi+d26Df20FnB2O18xS5nY
         fjxw==
X-Forwarded-Encrypted: i=1; AL+hErG47cbq+clVLFIY+mwEJuKgZ8S4ZCBqbWQjcUhUTtBenAaAAdn7DMwOk/PaCIL4KTUDSoCpg7jJbD7M@vger.kernel.org
X-Gm-Message-State: AB4q+uF/vlfGP2B40acoa50/JJGO+VODApn+mwGBfjGYrqFxk/uBr3v+
	mSFwuT6EvkU3VaXPWBmpNzEk6z+wMEc1e+b/sMbXa1FmJ49CSFUEWzJ8Nhyu6A6p9zpY41iEMCP
	IBoGNWhyzDYQ0RDWvwIrEL0rPzUXQCzYq/uZAEqm2WZv5+mLbFQ/TmuAVzEq8v7Yh
X-Gm-Gg: AZFdTZcse5Q6tUUNkNY9HQfqV9E2hszHFcCzcFLXg/Qdw4e+4Y/x4qquKmEGqUk3Fzr
	IH3jKDNVBShvpl9fTri0w9rzIPL0p+VSTVEky5EG/ezz/Mg338Cm7F8SKYmLh/1ZXRVsUp29Q5j
	C6OVN/+Erikmcf10m3cF4O7RuU9kjCHWiHWaxjnxLLGX288xk3pgSWzKoJ/NZp/x78tbNYC4IGG
	2kh5IAJqxnBLHXkX9BFRIaCzseKo+XqtDNebbelVTmC7LCyLEHGZc+XF8NiXZYY88WdnvXvlPj+
	AdgMCwjZHW4Atzn1GEddHYz/jX6zkKvh+n2e57oIo8ciy6pJczf4iWA5mmzOG2YQKI/tCiLoCXQ
	DJqIUhlMobbvvd4Xxh5hZ8zRiHifdVPElov2/ZHbYOzlS5fJH5fEZXQ3kb//9ldAnb9pHdJxV2w
	iy2RgBVIa3fw==
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr19460039a91.45.1798607456013;
        Tue, 29 Dec 2026 21:10:56 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr19460022a91.45.1798607455499;
        Tue, 29 Dec 2026 21:10:55 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm41042283a91.13.2026.12.29.21.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:10:55 -0800 (PST)
Date: Wed, 30 Dec 2026 10:40:49 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: Add PM4125 charger node and shikra HS
 phy bridge
Message-ID: <azSSWU+CdmsuetNd@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
 <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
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
In-Reply-To: <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
X-Proofpoint-GUID: ABnWQ2tNHfwuJ_PepI03xsALCxNdKMfO
X-Proofpoint-ORIG-GUID: ABnWQ2tNHfwuJ_PepI03xsALCxNdKMfO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfXxeG8EW6H2wEl
 K993/cY87W8rz6Dt0PnrP04brXxX1bpbs/BCHsFoa5CHzSULiI+of3ApwrlxjvnBp0gHGX4pOcb
 JwE2k3tZNRjgHO13N04/atE/RCyN2lcZKF7iQ8DhsucpspDU18YTz5pTwKSwuU3rhXrwj07O/nH
 QdRBsPk9LKFoHx/a4XOzbdkd90n0P4DZYyXoNn9w58gvUpWACNgUKFIN4W+igzdr1cL9CW8XXsw
 YMFMwUHfbmY1Z0VlOwPUna6xofjjjmi8H8/CKpHnozRUT0Nt5qrN+JGRrCnOnPlxuFYro9iwMSE
 EhocpGoyAVIVBLDXXK15TJx793cSuBLsH+HrncUKMEQsbF4dZpZj1cwaeSoZBNhmVd8eKys84/0
 p+IZgkkQHWW4ELBy3SHJvLxvmMTsPmyxlxMREBTzoTNOwGCsmg3tLCm/WR+5o+El70RWTLAUDlD
 Z7gS4QDmG+CVfSDxNiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX7bqp3pM85b0B
 PTC2O+EUJa/GTsQFDqEv34p/UFcvEWOv6W5HVW4zC0CEbHQMQsQv5LHqEdDVS7SWKmvVIoCzpDo
 X9If3QhDjxVIuWULHdwZfY3LDTuv6BA=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b349261 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pzrhpDlnpKhxDaXGNOkA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300020

On Wed, Dec 09, 2026 at 05:20:43PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:05 PM, Raj Aryan wrote:
> > PM4125 integrates an SMBLite switch-mode battery charger. Add its
> > charger node to the PM4125 device tree and enable it on the Shikra
> > CQM SOM.
> > 
> > Shikra's primary HS phy endpoint was wired directly to the dwc3
> > controller, leaving no place to switch the USB role at runtime.
> > Route it through an intermediate connector/controller port pair and
> > mark the phy usb-role-switch capable, needed by the upcoming QUSB2
> > charger-detection work.
> 
> The 'and' in the commit title shows a good boundary to split
> these patches on
>

ACK.

> 
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> > This DT patch require driver and binding changes for SMBLite extension
> > and charger type detection to work which are already posted.
> > - Depends-on:
> >   https://lore.kernel.org/all/20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com/
> > - Depends-on:
> >   https://lore.kernel.org/all/20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com/
> > ---
> 
> You can get the PM4125 charger node in without having to wait for
> the PHY patch. I'd actually prefer if you sent the PM4125 change
> in a series together with the charger driver.
> 
> Konrad

ACK. I will send the PM4125 DT change along with charger driver.

Thanks & Regards
Raj Aryan
