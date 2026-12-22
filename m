Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952981;
	b=MMXr5a6g6qX+XvggwkN2YGCNFAxprP9scwY4NpTuRKCzw2Vx8BejdHvmIeyxEPwwiTeZ
	 pSMDg/qT+IucUqkWLlNTtKkiHeJTO0FNhp+eIBv5pAVingTskLwwgsH6z2KZEFdpiHZY+
	 oh3oZUBvTIeXdUoyPZ0AcmFjSyD7qo61bJDdkJK3W7CpcJ3Z9jkgqPkktf3CgZv/uXbDo
	 x4x7kOKwNO8BmR9OZmuawUIgru6TczB3d5Dd8Qrj16goB4QzoLCwMwm32DF5wfuvh0fVU
	 7cphcXeDK5yVy/rdNMaGb52rGegKT+l+VkhAQ9XI2tVZ1Di1/JQXuLabmS8tRGZxVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
	b=mt3W/Rfx20Q6YtZb3BEPJO8ilOjgoXEmXlQHEZnC6C/SZPU8FehVkWayUkmqanPD7YA9
	 EeofAbebS5emFpQvUn7fWd0MtoINBUXRzozCMKmftPXS3EjUPHDt5JerCd+eIzWXPL8YT
	 GFFHzYgh6wDiXW2WJmcgqKgpx1Z3sKijzcVi3oPoTm6VJwwavXUtcAC4l0DaqLNlMQ0Yz
	 Xc3YuJ0gmqSOMlW3cpcSJvcLP3741TIgHZ4WgDShViEum8kO6sgVauDoSOpAcXXaTAi+9
	 GAvfouambb9ly4osOmZmcWkz0aAGmpHKeKurKvSy8Pvl5ZSVuBGKukx/LUQWZfkpCmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008FB606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSc21303998
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=; b=kF
	eWUCeVacL9Bklkb4cTINdDHUpF175MH8JtN2vzHaG6cwLflrxr/wMIiuwpqYyk3A
	2Y0YXrl+LQVxvx1rN48Alo8iWj8KA/CngyL7kj/dntDWEpoQYL9MbE68sXMGYexM
	0ffbLsBmYpQ9xYFKm3EuyN9ERPsq2AkX7IC/SGHgtup5UasypzRZMA2Vur/TP6Nu
	Vxduo+za9P0BOhVa8zGmtuSnpboHHvcVC2VoLBGxobP2kga1aR4AydHyUhVOFMfA
	hXEMRvW98NNBEi3dAqJHvtT3BnUlieiCIAwdTlOWQ+AfcggRWR912jMcfTdtEIrq
	B31fEIvEJNwHn3fHaJ0g==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta67m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:22:59 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8fce8216cso12043357b3.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952978; x=1798557778; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=VLAjN8KcL0XqBF4FNLGZQgbLWvLK+sTNwE9qp39ujzDslVgYA5UpXaT8WBBSQSbRkR
         c4pnSiirU1Q1+tKdzTCk7QI2+pTA5SKtIQyRfKiOW/ar96SROOw5YjCFrY1c1JyzlQS5
         HXhcb/lkE5mpseooN+EeYgtyuL6vuqzLVfWUDBtQuBZYwStHNp0a7oWejm1BuuJoblEY
         KldOxGYKA2faa7wVDTXl4Yi1NoA28jb9/l25QfdSg8hy0wbg6RUkiFlxsS8mxpnG3LqO
         LufAogFZk9mDldtBy/+NVcEiE58OMotpgZqJUrWfOl3qbrilm22BZxh4+43+me4TzQ7f
         ZA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952978; x=1798557778;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=OoICwhzp8hjBM4bQiaZF/j+4Uh7tXzZmgzMtX4caf3LL18ZODiAOvjw/1U1s9yeeeC
         MYHB5F653T8muSgfoqJr9ZBiDQoZLN6iefl9nMqqN5yH2lsL3n5JBDOnViS1mKpUkFOT
         BjZnaZ8Xgog7JQ56LaycPL729eKIoH3LTOpf0Ch9MmzG2YO6XV1rq/+QEmjf5FuDEcH9
         th5CXDmahbP2kb9QzRSCpygORe6QLkt5llB4blNhpBzd6y9pac+a7aNLFqraLxlR4UzK
         Wfxm0nT2KgiWF+2EOXKYWxxvgCF/jogZkVDPh9NeHda5U6H/aWTPtuQFimeWSVI/FpHk
         6IwQ==
X-Forwarded-Encrypted: i=1; AL+hErGS7TC+PWp53Cj2e4U8oMOXx+RuZV+YTlY3PsHKFmUqHCFf+b+bc8lsIC7tf9AkUI2gomfPfVNghtDw@vger.kernel.org
X-Gm-Message-State: AB4q+uFmmHZrLkJk7CnyFGYw02iqPWaA7dAk6sMJqKAIpqSUJKIJ0o4G
	Q4FGxOogPw383qhlEBFl5FoXaWuOXmEAfn8+3bARVj6mb48/DNp2Ly3L2z3b5EBNhRn17cF6AhU
	kAju+/hAhfxwEJx6fnLC1+D4VHVXuAMeAW0l3pK2vDhOKHz8QSCkYZok1M3aYs7kz
X-Gm-Gg: AZFdTZcbbS0cWlTQgLhE8hITh3q/96XY/lTDpVccIaogWx3Apzq6MT2ZoTJ5bd3llyj
	5nTOe1gbqmRXHfQuMBKGa2PVO3rVmymBBtJg2HV5UCX4tS3Fo8rfDTmw0mdHNdBvd10txBzQcKP
	M/xCikM08p8Ol8AX/c2DvLHulC+XHkSHytTzLMIi8VRbPqN5XejhSui5PvPHWmmQKhyiAbVWF4J
	bU96dQ+fUWIGEB2RNb8/cZiBlfZyRMlTdm5//n+8fIBsH1kcPn+lV36gajKYDxkQ/pYlOp8SraP
	oQ8fgKrPjFcwhoYPs4DG0azrSoQsG9fdEgxuwkFD03QBruGCgFp7pyNPDG8JfrSxvF6TwCtnp4l
	Q36D0XCNR5IXyN3/wShuVmredXH+cl/3HFWUXjEI5wtiMEPwkNfidk4Hss+Sp4IQmPr5rV+lL5j
	/3UVc4WdPNRQTl0PHUW8Cx9v4cBHHyIGcvxTE2zgwv5MQOnsrM9CjmgV4=
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844297b3.13.1797952978273;
        Tue, 22 Dec 2026 07:22:58 -0800 (PST)
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844147b3.13.1797952977588;
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5d4b5sm49649107b3.12.2026.12.22.07.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com> <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y> <179786915085.75427.12696942905916941345@oss.qualcomm.com> <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
Date: Tue, 22 Dec 2026 10:22:56 -0500
Message-ID: <179795297603.17988.15049690453539911860@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a95d3 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=1aiZZujFHS9p8XTvn1UA:9
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: 9R1z8dwjV8fR21_QDsNPk3-c5C3UaCXN
X-Proofpoint-ORIG-GUID: 9R1z8dwjV8fR21_QDsNPk3-c5C3UaCXN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX5ygME+03jRQp
 N+h496bWmgxs//ZJkRUDNFT290z0eSp/FiyJCHWpJiylH58VvYWqvmcUR1hLlT7ycZhwmAP203P
 BQDX9mEdDzu7z1p8gi39mM/LZDUR2MA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX9KUP5R+X5inu
 YhVNabvpjMM4OFBRkYb8Ul+I3RUy4RwQrlIIyq+rHzcfKNHtli7h7d1+xnPeh6Io2vSjIXEcJ2L
 zN1gRkr4KVWGOtSMZcUreNQsoA6eJVxCkuv23GJhKgPpTNujMZ5l71ZvnvL30Kh6Im78JXMJxuU
 krogPI4ZLU9xadQeNEl21Q8WiXrsqWw7fxMTlQfIlfoPKKtZAAHR6Sv1hWNehZKP0vaIeJ97Ueo
 mw2QWo9uEsjX39Z/3IghsVAaINDU+lsbIKXMd3vI2Ex2t6Lh4Kd0eb8OFEbcmHBTIRHNO4fBAsV
 OrfT+smPwFzk4vY+PGdkY5vGotSivzcoErwS7aXSw0sTjGQ4crQEPMXnPxAjQWJPfoD9lx8I6gg
 T8BeGmXdOLBLKbimDqD73+ggbrdn5GIIH1GVr0cGOyil6rID9sccQoulgEDlKjUTdcVq7vGUB/v
 RWc9fxk136vh+EpFZjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 10:57:11PM +0800, Shawn Guo wrote:
> [...]
> As it fixes a hard reset issue, we may want to have Cc stable tag.

Good catch, I missed that. I'll add the stable tag and your Tested-by in
v2 shortly.

Thanks for testing!

Tyler
