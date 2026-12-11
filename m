Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994477;
	b=u6CLh1QLoptDnGneLKjB/oKKX2oKnwwzSAncesJMLQivKOc1JSeUr4jtJ5F+JEPn6KXW
	 7LEx9LsuHBxeL44mZjr67Ay/UWQv13o8u+YbffzGSvCxRo5/pFnq1DOE8DnByckJb4/ji
	 OJsyIRA/92b2MdMMsfRC21vVEbUYRBfrIpmICgLi7Jg1BBDJZQcOLrIIX8ypAP0NpmhMR
	 JnbWHwH4XQJlcIRqgw/Kh+OWghGlMeQAirqSoRKG5/CoRePITxDTk+lU0rkyX7us2MgoZ
	 c0uW1xa5tJjJRn69gZxpgfSfHajWHM3y1r2NxENgOxEdGqmXyhLoUZjPnWEA5XaLjVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
	b=ZXGD7ds8/qno66Hj5VFKER1x6sSjUOYS5icy8W34mFsnFyp0NV2j3g9lPP4tg/krVDMW
	 D+Cgwsfp44mbDXa+1HOqlsicLcNisGjJxT35r3xy3duOId0a/u/zmIgYeeXfWzdZMVcPk
	 Vnt9B92GcJboXFlEqvcGWFzDvG5gDmj9y078Lf0PpZYEXzmHi8Tgf9J++kKbsnWmtnCVY
	 almy2r/pCGJ0WSrNpmo/+EY6Jk14ctFMtx8n80v/wB/B4THoCSJiGyIhHpakyXEEzfzJD
	 hd8CYDpjHK+fWsePIFDf4Amq3+4k25ttEwBO53hhfApBuHw0eIWetKjmCC7tEKbpHLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jy4I/Y46";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RhPRnxAW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823BB606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jy4I/Y46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RhPRnxAW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRDi2956569
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pddUBh9n2k0JUDvkHRm7cUBs
	1gQj0kh0viEsbHNWJUs=; b=Jy4I/Y46l0cuII7whJi676nDSunmU5AJSQOcsWlX
	WGSEqYpU57F+3dvO3d+WEFmsW4Py0dsv2PzBpSYdTUlGT5am78+osWUsDBHNPcxi
	jAxtL6hsO81xdQBVTp32tlHf+6aECUVqIePkNLOecASyT3TzXRsrTDp2V00lV4e4
	TPsP+7nEajJ4Q5T9qHa8RoTRIqzC7ABX6MAowyz2tX+hS9/dhq9voa2BVzKodd/4
	qdQPoUM/088CEaYcEKrYoniuFAyAq2MWnCqAfv352fWi/NWzyCH55krT1wqFC08Y
	B3JYzz5sc650hNxlXgBz6Kk4cfkrpKy72fdk/Al7nKo7Xw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw32fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:55 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ecff433dso795502137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994475; x=1797599275; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
        b=RhPRnxAW8woJmWC3wQ0fW+hwAqojL1t08hgKVVePbPB/HG+aTRsQbs7bLoX+JEYqYq
         aoJn/a92bFkN73524Ge6hzdR9A/iL1pmn1CjSS8eT5noo7M2vws1NudZppeH9ISR62XF
         Cvu//yZ3jhZ3yBQ6DqmWvl96C6sCOLwn9ojyEhF2tz/eIId958M78gNdkTcpsT/c3m+N
         UP2KMk5mOfVQkrUW4uSdSOLbZwbuyxcQu7tMxJhgatJ4VncVQeTIAhMeTorP/N17bWX5
         ya7y3MC2sybeefD3VWZOZ7SSZsIkEXEGMc3VuiAaLaT2CY2xMrHguaSa+sLF8yz0ZlME
         aHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994475; x=1797599275;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
        b=bzgIIqnNMQUddKAMfLbeH5+jRGVn2CT7Ch46RqwXZt4C3hv4aUZOG5305WfoRxzcW0
         0bLtT7v1wZOiOKSVxjJ8T+0yuacG1Q/th8ZuiZqvPOjuzyDHVQ0EhYxjtLHi4+NOJ2u3
         RVI9vO//9BTG3aXPOsTJq221qnV0iXZOnP43NUDoZuBBSTExOatI9ztJJ7N9SABeTObN
         WLVaI6L3gI+6118E0n7KPdJO2U7Ihpq5kl9q4PkNlTnTakyRLYbuBsIUYZoNPr729PPb
         8EdrVZgogbZnywl61jhK0c4XuP9TCwmRovVxTkLgdHHuHCDnLxFYb67BASZac33nz3FZ
         niug==
X-Forwarded-Encrypted: i=1; AL+hErH3ak+uiV1Jy0DN3iWi0jeaT3kriwYADlYXl2HV6Rhswv9s1PIYwWetcur6lj/LBOUE8sulcJNZotb8@vger.kernel.org
X-Gm-Message-State: AB4q+uHGVAdZS0zF6FvEEf4zJdD+axM8UCl8iPflcZYtRp/IBo98j9Fa
	TeN71GjpgemNlR+nRTpGl4M0JXgyKEdIl5xxCYVlHqLTpli51wgYXy43hcgsbNplR5Dzc+/WTjv
	qlizzPzA8U0nAI/5Mq2PKB61aINQeNQISjL5W9FmyDpzKJ4X62hZWpetxr3GNGfM/
X-Gm-Gg: AZFdTZdE9Rh5ljTPvs9vQbF5n4KlGr7FkZb6/huGEqrMOXEzgQTufP+jrnlnAXqLGqs
	Qwo36QybU9qFR8T38yw9c13JXVgOiPj0dd/wB6+4uDbIjHnRDxZcriFBk9a/5TcXJTFHdNOM6Cd
	+YzGvi3WXQrlS7fGZLTuhlzdiqxKeq4uvRztez1RnkQUEdo3cM3y6/KKpsxg+ZHkUS9DhcFGr/a
	LgTOtLg0uJ4VSNFhG4/zYilohms3mPK/wb4ynQpDt3i6ZgUWKuGSSQ+iWIP3pVNwKyJgWUcSA20
	ORoBGBhGUoxb6LZPRFmnjDLAatrFJ3O27lXEap6c7Ov0Ac3kp6JRAtsoVAPNjapCXu7XfQDvQKd
	iB+xTMiqs8ihiSp1AtKDKDCrUzUbS0BLZ7qXC4QSlKTLoKr/pfE7hGZWtqx/PHE1oUMws03p48w
	==
X-Received: by 2002:a05:6102:3e8e:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db73416e1fmr2052408137.34.1796994474639;
        Fri, 11 Dec 2026 05:07:54 -0800 (PST)
X-Received: by 2002:a05:6102:3e8e:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db73416e1fmr2052370137.34.1796994473812;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm5542958f8f.50.2026.12.11.05.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Date: Fri, 11 Dec 2026 15:07:51 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display
 panel"
Message-ID: <d6ogppfv4xgueajysvmdqqrd4t3i5elk2pa54tkphrj4cfaeye@7iti5n46p65f>
References: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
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
In-Reply-To: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXwz89ElGIctlA
 vWGvZ6MM3EpdvEv8FzMYYfjcGr71gMaBSy8lp5qy9b4wvMnMlLVtfWNM1NatyqX4rIoKSJIcArA
 6xUYn+W/HfqgIr7QTPoceWbY8MtvtR9Q03Tci+mj/wg58RlUNoRZCd66J3DhdD33R9e1KIeXAGH
 icEBly8D2Ghh+agE6CchUOUT6TnLuO580k5F7Iw/VXFuJdyJEPzjKdHboI2+DQUfz482z4qKlhT
 ZM/J9m5rMPOqBrC4gFBw7pk7Lmw705NsxW3oZZQvIY3X8lmlVyTifCXmCZbPdvDobO0cEh2CHvN
 8bkVy9W862cAa1JTt9cdxNt9krMhdWopysy86g/h2l9qY6DpriK3Wo/BtoyBv4vRRklM4GAdcvi
 YmIHzbJtPKLw6IWrg7imEaTtr8iCVb0jgEYYKtyDzjfBjDBFKaLueWtbynmC+jDVDctobsmWsPb
 JJ/KlpzQen8hWY5ejEg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf5ab cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WVM7Qc837_KuKOoYwLYA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: EBDy1_gbkKmW3UfCqlaBV6H66-rPOhel
X-Proofpoint-GUID: EBDy1_gbkKmW3UfCqlaBV6H66-rPOhel
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXzusY/OA15ggD
 742TQJz9f0XIIPcsmcoeJ+eHrG1Af85a2qPpGA12V5RRhMGR9YcWxab/a2fIk2I/EOPHyr4++cq
 5KVKmSHRnzLIlQuAPM1KadXYftOxuOk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 12:38:26, Bjorn Andersson wrote:
> Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
> panel")' enabled the display subsystem and declared a panel for the LG
> G7 ThinQ. But DeviceTree binding and driver never made it in, so this
> commit has been a source of validation warnings, while not providing any
> display.
> 
> This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
