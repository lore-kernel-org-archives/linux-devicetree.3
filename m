Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052888;
	b=q2jj/QIwriAKPKTP5chqo9ubehmHoWDXv9jD5I01wMSQJDviqyqmfZkRb02noBUWrkK+
	 /iSzYDysbeBYAZ3pEXpa7JAO+YcpNFkyJ+M+FTA9tRLBOkV1XZLCfOryeiCoYEQfQcAr2
	 4MfyO5uPjFDj7ynFS+996Kgwz6qNG6oTMEBAtSom7HqOjJcnF4RpYfqhRHtNKdjSO5qVw
	 G2z46bBt1xd5e1i9i8EJzQxo+zUzmvbu1Yn4cRtOURkckC2ctXZZ7IY0sa+pmjbsoSIyL
	 72GuH/e8dlQMToMCMuNMTYLuHn82zzDY1CUlOJm/j4ojFCoMMIFeIjDGZd1FK0pT/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
	b=5fsSYfc9XHmYubtmRDIJJSA/SM8d84SYJcwTCAvCsXfxcUYBLBE0Orn5zg5RB30/WPgk
	 VNbcX8qPTVphDOStIWPSM4Mp+lZc1Ibygx2hBgn0jO0AA6jMj9G/v5HW/c7mzbJxF1+ur
	 MONwYKJm5gD3H/iiG2b7ePYbycSLbt8wusrSHT/Ho7uQ5d8JL1gsMrnHWGhhJt6nhyFK4
	 v1a5D5V155bjz5LCRf3Cy4uAcLg0yshAYBeSlRaLnwxTxRxDm2Hiygpz53sOktyU2YpKX
	 fLwR7U4DK8su9wU/T20kgh4GMNmLWGL2tQlBAOO8a1HNDgPuEACdjms9IgAXAWMBtaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B63606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B63606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8IY42348525
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=; b=a9i6JgyVjX+/DCo2
	D0I4VtyB5TnEMrRLi2GuM7+PQw0gcDzeaOdRRYpvaoKAo+96kREVEaZALQBZIDRj
	EZaf/NkQnMKKitMEs00I20ySOKMtuMUQ7CiI/poqPViS4Zeel623S31xIgWFL0Iw
	MciI7QnMO3or1Mf66qM9O76awDf06qqHn8qPxAQZg4oSgkBNasIN7yj/dF8bSEFJ
	92d8q/d3dmTm4JEsHNNiCADdhJkITD0ItgpEwo0q4v7VbishPFOCHtTWJJKM7d4H
	VU2Xd1nXOo+gaUGvGNyclkBb3yqrsiVTESR8xwWpXz5xN3JtUHXAlsZrixmUkBTK
	Vf1ElQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793h8p3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so10996650eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052885; x=1796657685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=T7sOj6f5FsgaijUbAtnXBcn06m2JXACf8rLFECDrnXdPU+VJiozs8fAvq/ClH69QjY
         tWAC03HYcRKO9fpDb6KZwVv7ysAZ7HyWa3up7KOMSRiSfRBlnnNQA1CToTMxxD3+qXu/
         5kt0ftE7wNOXYWUcSQfw8b1GyLJRknrWoOUqCXTEyOZz5sokbP70RAgyJ8ZC9wOYiH70
         q5IDo68l7xpGafyKdQZ2lHGFWvJGB4ONE8slsl8hoa6i2slx6u5LzRlXPrG2urJcU/a6
         jUtkng4Twk5kAoB7f8X5vhz2jEKgubbZNe5pJI2wZkNCogy0XsGpsdXZi/4sDJ11TOMT
         E53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052885; x=1796657685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=tpN/raZoLT+D5QBWFtWP2FoZLMHfxJ0PuQAX+SeZRIwUANWtNtKMDSRQMkJ8F/LUln
         4NUeWF9jFRFrbdu+asIyB01V7eiAQWQRw2TQ/I6tXQn/AHXPKNoH/PEr4F9HAS/ABZlH
         45GdOGrdyjh6qQxnI8IGO8PDqU5m66KSoGvGHpfWOf6Rsz3e8qaTdt6d1sp6GamnafAc
         GqhWWE+XPaSYyzp5mbFjvurVQcYEz/lNWCwC9uy5hXyorzU6qvG9NelakkyBXR1cnZpw
         a0HNv2dF3djrj5VusjrKh+1dUVMtBVMWzVTabJS+YwhXeQWgUfO3FgrGFAgnurOHdCfh
         57gg==
X-Forwarded-Encrypted: i=1; AL+hErFvp9Es7kNdU72g/YkEt2MGFUKOflI3kcjQiiQnbgyO3f2fLt6zfOSe/zqYS++3i5903FDDW71T3aam@vger.kernel.org
X-Gm-Message-State: APuU4Z9HrqKQJLoY9f0F5Xftf4LdSBS/msi5qsbs/eUsVS3pQcamTYgI
	4QUpeOYd6JkohTIpwQ0Y6eM5/i0eKWfmE77U34Lm3+ph7uoHr0YkxPvMS53WWjKPiitzbs2eo1e
	au9IJ5f8QquOybGSisow8R9KvbP05jdnK91aGr45nP9+73lKk/zdrQ/Wct51pCwvn
X-Gm-Gg: AZFdTZf1HE2YpFax/BZYQDC+nppSo2OLHNSOLTxqosMSH2SV9qm3tkXlGZOKmIqaNj2
	glBQ2DEnIRbnszJQtZZ+1Jt7KA1PUOAXBae7gmEnQ6r6fDzJyLxM35j+0+Msd0It5Bxl5eEMFIG
	ioZgIWJGNO9dlHcT6PlE8RTrWDmUL3pKuZF5PBdV1nXyIXX0DMzkg2ifD1ZrIpHdJl/+xVQ6VH8
	ta9665MpkhX4m23T1+iku230G5c1ErZLOAr5csIfGVivGH6bt2gnKqytDmNKSLrVsNZXp+6jk3U
	waIAcMj5xcrtQwX5yRw8xnQ+sC85l8xDVFO00/2tLTyDu8l8P2bH6r2pXoBCGb95MAdWqlDti/2
	bhiftCc3s7Ll0AvS5yShD/Nv5IYJHr88TU61IrBmHbXBxKoBKLgT/K5k2KGSAlY1Ob4o=
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815577eec.9.1796052885178;
        Mon, 30 Nov 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815542eec.9.1796052884415;
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm25240285eec.12.2026.11.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
Date: Mon, 30 Nov 2026 21:04:40 +0530
Message-Id: <20261130153441.3162255-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-1-112cfd63438d@oss.qualcomm.com> <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3nsAk/xc1DaP
 NDy6kB86WYcXM+a0co/SVLnxukJaIyrw0w+eG9XWVYJv4SJXCuJrZ16ilZLCmBC8TABmegm4+6f
 whp/AtiurV7pSVjYp5cLUbU77mosYiQ=
X-Proofpoint-ORIG-GUID: e07WLIzx35pfVmA0-JRMWx7EqFT5PPbL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX5TpBxR4+Aao0
 D+gvJwX0HgD0EZQXYIVM34TmH9XqsW4GYFdmqOlVYWvBWXirYfHfxSnDcj2guuTMicjnXcE9MSa
 vukOp4r0veF452858ICOcLPOQhqI8OUmyKD5bpOt7hL9NzGQmDOQ+lISq7yE1ZsTodgStABx7q0
 +OREaWqC5Dckc/9do9SbneUKzvVZtTQTgZLZfXkbtjraXG7Bv2WrjLUmeA9QCzDAYUwjiZFGmat
 JhoHmBteWpcoeE1YNOB7DnLI0CzVa7zQnPWbm58D2mAw7IOio2YzmDMh5iBrI51uIRItqb9aAYI
 DURSPkv1Uz++/dDujrAA54X3i9InHMqVj9/8Fv36gJUMEkwlOZ2sImqLFZtlMXmtiYKJfivTPZz
 tquoCW2SH/s5nRq4PPUQUrbZl/x5vtjSzEfPVtkT8tweOqZcX7qp2o8pPeyjaP6d00zdIc1Vny0
 zAxVNVCidJ3okwV0ufQ==
X-Proofpoint-GUID: e07WLIzx35pfVmA0-JRMWx7EqFT5PPbL
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d9796 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Ap6vfRVnvtqi_6b7jWsA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:57:41AM +0100, Krzysztof Kozlowski wrote:
> Drop, did not happen. What is the problem in responding with testing to
> appropriate email, instead of to cover letter?

Agreed, I should not have applied cover-letter tags to the individual
patches. I will drop Prasad's Reviewed-by and Tested-by tags from the
next revision unless they are provided on the corresponding patch mail.

Thanks,
Sarath
