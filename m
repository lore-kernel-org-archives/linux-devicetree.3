Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479645;
	b=gcEWAvpY0sUNUjUIcSGIwFkQOfECsZLnJXmPG8U3VS8mbwPjNOBl3W0Q/5wAFHw4ewxS
	 4GIztPy58iIFbwRx5t3VLWsr+PKuoi2nNH9gdlILooMay8m8PGsKeqoghQDX77Ul18pSo
	 HVDF7iLjMEg8q6cZtHQ7xraWCbWISgvvUAo30gbzGUK/7Sct8/18L9r0ZM4GzVTDRGGSj
	 64FjL9JIUiIETsVc2SiCeEc2d7HiNwO854NNgfPZChId1xWHFfy0NQ/pxNGKjk9Oltpz5
	 aqMuaD/ENtcEONlUatWuGJ+Pb8gPYivxnIkAuehzIIZOhy24NmhCYIpZvH7bllRLLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
	b=g8xA/9uvcWXLiyf+3JfeUdzvOg40ft93rgsT+2aqDMxc+Oy7Kiq9obIr/RAek7heakq2
	 L1vxApNiYIOY+9LK5z8+FnNjRaPmgXyHWPdi0K2rf4AJuvWx4YbOpnoA7k3EEaqDACKxJ
	 CfErUq/BhtyZQc2ucc/Ev2RV9T9giaFYyfvGdQHnkkTGepVxNAbcHcqxAH/RnC8hBGKAC
	 CLWhxK/+y2rUj6OuQ7UNzNgC2V5MN3SwmEYzzCe8MHSGKwEApz7RhBnmF6Ebg0DomCkPt
	 JYr1DGRmpnm1UjIUIedKotW4ilUUwc/ROo7yPpgfulSNqJhQulSrNI2vyEozWSyDRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeIHQGHd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8278606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8278606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeIHQGHd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFwaVY1644451
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=geFbj6+/tMqfOuyOpabecQaE
	+UaFkNEZvi3F/fVbdKI=; b=KZiGSpD39Q+sSFjz6SKTSIPSmGV28qNDkgNALF2W
	/SPM7NLGCEBStKrnoDCRvTSoHCiWtW04jvf613yJDQkv8XfXooSMcPFE2E1b4jpe
	hy57PSga5ovsBY7ZjTb4rS3VdOJ453fbfRnpOn1YfxKMQdbiH9XQTT/ecGN9jPEm
	t4veFSQ9zwthashyvpqNxUE9/WV+Xy1eppbqXcgqQg7jNsjckvi3h5keh2hNDtwA
	d/IdQd6FbieJzmjfWpTRk+yZjbcx1z4sR7MNa3t2dbAq8aaIqF+iason51ahs7Gz
	ztWHURyP/xWRr3UHkA54nCEgUL7uSQsWg0i45bZ9FI+iiQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvq89xg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:40:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso905836685a.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798479643; x=1799084443; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=DeIHQGHdJeCKMhHSIzvwE3Tqx415k1jc2a3uHPEUr/d8CERwmMkpP2uJwBi99ZlRxl
         L2l0ibGNFNNZm72PkdD1TcLwfAmGiFxeIUa1UNqOwQuC0HWxVrZ+pddIqWEyZmSJq9nT
         zSsu095io4E4dRhkKePTLWWJO/j/ZkENIcub4Amt1uldu9AJpbKmQ7fxVyALAXAcOJ7M
         nc6u8kolEnO29BJ+d2POLNtHpD7nZ0mUaGvff7b9FCp2NcU2r4nM4L9CnJsEGjMn+IN1
         KzmNYYiwDwm9NU1Paa1+zXLzrm43Vk9kb+AScl+rDhmoKHKps1AW2mQZprcInJ43aZXO
         alYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479643; x=1799084443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=Jv+b94Iu/btAempOoSy/rDDVNywpjql5U/zfyruRALM727frtE+r5btwsCBqYycaXN
         X1HDyaG7qBejgL/lBjcExNmtjPoKR3dpg7a0yOdrK5n7Pmh7IYPTBmHg5V7BDNx0gLtW
         /43LCVwUpVsDhieXIKjb3cjOUV1kf3VPUZH8cssJOkIG58f0P9hCkiJ1Lfwv3oGEi0Ir
         EiTBoxGXznQb7TrDZyjnKo8grRqVMF1PIvJ7i/dEZc3Hb0GH6BiKC2tRX2A6eIRN5V5g
         7BuIAJwO9Xz0Jj/5skMpNbQbsyWF1CCBCUs8c8TICjkC6F9N3MknRypWKcj+yv085JQp
         eICA==
X-Forwarded-Encrypted: i=1; AL+hErHLmnl3fh6xdCBVZ9aH4BqTryw9fIZuQ0A6rxbTseHo7PsHr1XE2CV3s3sTIS700lKTjZFEYvLvu+Ps@vger.kernel.org
X-Gm-Message-State: AB4q+uECGbn35xbe5yNMP3fipsRff0go7KcfPWN8TEd2NL0uhB8sG7x2
	yPecA/4hYby5pa9e3fjp6De20OErmuunFecaAPxi3rp+9vX8qbd9rqUFzo4IN/ECHzc//5/ZWj0
	G+2K5/+pWQR+ZedETpz71XLjzSFupDw2kwWsZ+L9lcfdbmgEUGvHlRJj7/br21kFQ
X-Gm-Gg: AZFdTZenNSARkKBbSl+RerhvFX4ljDsO8HSjQHpDtItXgbCIeQMunBMWER6pMhsVEFg
	KpzNXZnxhGKrVg3cDBXCn6DIiRKox3pKZfa5PCTG/D/lp5oOpDIiq/UDWpUP7siWuGYeBXgf4Mm
	inL7N34ZlS2w8stMrBgCdH6j9S7QccWiRf5wUDLuy1Vg4sZ9SXvPxVveRNQVxJpNMqoHERHmThH
	vqLrDGJaEFr9zIkp0vyFDAcBJ/baQYjCVJRPIDWKlFx/b3IQEeuS61u2wKVcknqjymRpIzkut8T
	KtSUaKM0EjYh6TzQXHIP3TamzH8/EJoXsuQWYH09krn5IeWi6SxZulEF53pSYNqVCp+FquaQizz
	QQOHTwJ3huRHBIbsEuYh0BD3Kp506i22/JUToaW6OwSlTnoubCONoQpMnk12cypc3mbmzM33Ias
	SrqcCH3eBEM0cuHOR87uje7dxWiva4zBXDK8ZMFreTlBK2CsguOEmtww3e/LZ0L2C5UD2KsAIQ
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707669285a.9.1798479642551;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707666685a.9.1798479642083;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c748e1f8adsm313598e87.37.2026.12.28.09.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:40:40 -0800 (PST)
Date: Mon, 28 Dec 2026 19:40:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        sarthak.garg@oss.qualcomm.com, pradeep.pragallapati@oss.qualcomm.com,
        nitin.rawat@oss.qualcomm.com, shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
Message-ID: <ttdqaxazoxyiih5xuoi5lfqve27y3lhs7xu3uonusokijj6ry2@jxo533t7n2uc>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
 <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
 <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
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
In-Reply-To: <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfXzoGz7fXWOkU2
 E/OvBeV5PPJOa1jDn3h0BF5Sr+M5erjAW4sAtbfaHTVaCdBcT2bTbGyvKI8yGTJj1WW2Ha99bUT
 Yx/iz8+r5+4La0bMIFUv6SKf4mPdDNskRjQy0N8hkw99ECgWHxlD/knotwvu4J4NX0KmOg4s3oQ
 7O2G9eVU5kZ3tAXYD48XO7As3XzrDEpS3qHXFyhim1+8zaRYMyu7O4HWWKhU6YhlbQiFgInhg1k
 hRKNmrOmGjRSJV+YYHYGJqffGpYAzqHtLkvVHsBL1WPP4B3YfGYtUN2bvfhJ+QxtaAEudrHmwO9
 OG6DWVp92D/OLgTaTO0shiCAzwCSHzprV+djuPwnLFEJaTdN0Ktxe85E7kNHyt2H+pZQQygiW4C
 d7oCI7bwZvgu09b+s2zU1bwAB5vxvco28fg8OsqM7LARbPp+IzlVHfI+tTMlAaoDIMHMo9mvg+e
 EfYyMcqM9//BDGXMWrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfXy5XVbqBujN4T
 y7fWHPRjch/f5hWEKyUPUKz2gw42jYz95Am0tKHbWyzH1qIQy28S4RcQeeOuZsWcKP1wRsM8J9r
 s6ANIZQnIuN8Wvqaje5FguxZBRjmiPg=
X-Proofpoint-ORIG-GUID: GhKDsEnpp-1KCE76VDuylmAg_lzLvYxQ
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b329f1b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=JVChw4tTALy3NKj5S0MA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: GhKDsEnpp-1KCE76VDuylmAg_lzLvYxQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280069

On Mon, Dec 28, 2026 at 11:14:49AM +0100, Krzysztof Kozlowski wrote:
> On 14/12/2026 11:00, Monish Chunara wrote:
> > 
> > 
> > On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> >> On 05/11/2026 11:19, Monish Chunara wrote:
> >>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
> >>> using a device tree overlay.
> >>
> >> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> >> the board, not pluggable.
> >>
> >> This looks like pushing downstream overlay approach to upstream.
> > 
> > Agree, memory is not pluggable, but selectable on this particular EVK.
> > The board design allows enabling the sdio lines to be routed to either 
> > of them based on the DIP switch position. 
> > 
> > Hence, the selection is required at run time to enable corresponding 
> > media. Since the host controller (and hence its address space) are shared,
> > eMMC specific properties are added via a separate overlay.
> 
> OK, if this is hardware dip-switch, then overlay seems fine.

Wich points out: Monish, why is it not written in the commit message?
PLease update commit messages to start from the problem description.

-- 
With best wishes
Dmitry
