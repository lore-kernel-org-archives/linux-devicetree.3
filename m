Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033819;
	b=yDDPChwz/f6QPQWGRe2/hzKpFzvdAGRr4mRNuNBNdouvmfL4DC3nHiU2ZqOufHOGePL7
	 VFIyNr7QLQT97eT9xcywIgZBcGMSv8aHhkD0I8mrmqmNeES9QK8DHlDc7s3XDHqUOUroZ
	 ZHasL9sArVpEtNW8v+KQEmHyl9DaPscFg2R0I+H1ihlfMSE6RaOzwggiPPfmnXxhWbeZS
	 GrRqQws97lejo+E9pAmCu3Rqquknr1s6xUVGY2+sydkddLUi3V3GwUku3owatoI3F3as5
	 He0HPqxFiJpYQZCchkKazIdg9PRAhsh8AJL0ZMpDaDZeQCx/QS8k1cV08PVZtzaVsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
	b=O4VFv8g8IO5zJiyvul5Dx2LxnbPoNFoVC+tOiYXq/dMT2k5ayiybzmPxsjrfXGaTfLGB
	 reL6JgLU8av9y5Th7j3/e3t/GNXB8fTx+TrD3GtW5VEtXyGW0neeESEJp0R4Yhw/cCYTx
	 J93Wf859TLtSbfSGbo2qd7wqP/8LxEAczsjHO1g4X3K6hcrkzVKMQsEnUkLltDktLTPUk
	 knHo4VCBt6W87ZFYE7XiDIqDVdKMjbGCM8cql5SIDk7CAzXKNSkOeeTqxhH43CAaUwCj1
	 JFd3UJlUE2yg4Cv3Sgh/saNPfAaNYHMrw8RZQ94tiXEjjy/Wp0dWoMNA7Td2XjhdOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72910606A33D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72910606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8En1866284
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=; b=BC+8kRI+UrT4J3hu
	8SeJvCchRjWVwBqJ4oqgZcxQlaL12uXkmjBcdpWkZxSDLQglm39Q0xlGCpEeP/KP
	vkcCqHvHS6Skm8Ps2BWxkF8rGJq/pt0y2ibDcnNOAvwEDrpNBJubhraifsDbVKSI
	MRZdiG3FYKqurnf6VN0yTDEFylcRvxIFV4Q/K7F7SWhbZLj/VdF+FEd5PuOj3IDL
	r9FzF2N38R96VEiBZ4o1nE1XTpusdWvyFiB3ZxdeZhl41ddBazB3xc4DUgWuBx0B
	L2DDihOWfhJlgxCL8hVD1crQiEHrvvIIqTTcdISKf1/MBi2MUpHBgU6zwIfaKHgt
	S1N0hQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dtyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so1180194385a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033817; x=1796638617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=TkU2qPuQ5Xw7JNhT+RM/NfhEmOJEbbew2vp/uJjac6t02dC7l94IBURwugNRBRcyn4
         PJ4hfjxOaBUIanbWlcHYrJJ7TstDB8ahZIOs6kx5JNyu49wHy2jKHVZ77ROxBoFE6XgZ
         amWqlCA4+UdSO8/KywwKQK+SGB4kwoxFQvnP680lvE/e7/6v9uz6N12L8SBm7bOgx1Am
         Q2auOjgmf2f50RDVuZWLsmN1znmGEjZkNsG2jfot+wDW0Bzutvp1L4uIO4wVHPgwaKSo
         ZmeJb7LpXa+49JEQ45wgTsGmNt9XWyJ57eDV0y6Ep3E4vPhvqhy0CZXJH9n1h3UTZIDG
         HKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033817; x=1796638617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=yWRcX98GKdTg/ScfNaoNdGA/JjMonrAar2O9CiSQWu5qJVU2is1j9F588z8h0Geo55
         MHHsys8jCMrLaIQf1o0mwaXjLLcDxxRmxfcc/xpZnffigRqX3CjQKDmS3mM6TQ+RflIn
         V6cM21817V3Kv6HO7YgVIIszGZO0gTPc0AEsMJlTyX0HUDpL3PUp1d1HDIwBDdkhNEPM
         /6p4aS71gBukVWb7u90WLihPas2NuWB4mQE3/pPWmEEFbh3VWoK8zf/J0rN6xskkJciz
         7ZECSilOAweygcV4hyLgF4nAm2t3yDyy9K35DOJFpFMDaGnEjVjjqhhKCjhbTK4D+pru
         oaow==
X-Forwarded-Encrypted: i=1; AL+hErHMBoI1PdKl0JaAcBHP8Jl1QRmkzSlFR2X1DiKVDkWRejwfTIG4Ak2eBb8rNVkHL/Q6+4/5qCLR92O6@vger.kernel.org
X-Gm-Message-State: APuU4Z/dqMOv8PNvJkQHGaZzAOiAwln3Hi2sHH4rSNFYtsdQR2pYVeqt
	dS+3fZumQPOM0B0nW/dqgPFXyuRypu3JBwqhPqFxxJ/G0X37BhNs0eAjz7WHin9SQvfImcXqyAg
	M9uVmkHmcHi4ckgvjy0N47eCXTnGM/GPELe2zCEs8BQfcD859j26Q8zp80AoCLBQP
X-Gm-Gg: AZFdTZcj0UmT5Q9U4N/NoTKajEg0MgfddnosOBNnHCtBoo3aaGIE88qromXlVDN6cUj
	IeBMy3UeAXgOoKfpZqIEz7enjKjjuyr+Ea5XZ4Vu0RnAwQJdIBZjK6XwQVozS+pSy1v038qnXgc
	EE36en/zcSSB56cR3yvgve4GVNN/PgPtFabsd6mmra/CrGRRwIPClangqOcjlasvg09nL5q7N+F
	+c+L6HulxsxuUqkgxqQb9UbHpmbfXgcWPZFFEWdJfyBoqLAQGklfaX3rnHu1+5iS9B+dW3FIUbd
	oIQzArAirTaVOPN6ka78+G9qUfSlOYfAsOUEvRgT/6O+LzNMHPiTqee1uxogpcmGWS8/p2kuJy2
	NBXkWF+Eaxg8w24LzBIrC8b6EY2BLeQcBGcuRlMy09agUxsm6kzAp99Zl+2rXuoCWu/m51ujkGA
	CGX+vWFwj3xp5g8b/3aHVHpeeL9WwMYULBa+7BfCjyNkmdu8zgn/2WAizyxPxcHg==
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799394685a.48.1796033816623;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799390685a.48.1796033816077;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm960347215e9.3.2026.11.30.02.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] pinctrl: qcom: Add the Molokai TLMM
Date: Mon, 30 Nov 2026 11:16:53 +0100
Message-ID: <179603381041.18475.9152826261752552037.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
References: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sTbWOhV_OMMAapyCl7G8CK-5D0d9p6QK
X-Proofpoint-GUID: sTbWOhV_OMMAapyCl7G8CK-5D0d9p6QK
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4d19 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EqrbEwyczv4Pcu1UhXAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX3k0gGr2B/ErK
 Yr1oxnakn+R04tX7RBIDauD3WCvnvhF/0Tvh6bVQ3/dtMZo42UndO+SwmPyvnA7zg59/Gn5acKk
 ygOh6MMPAg70jWlzEO+gf+QVjOv6B6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX7eRa01oVdPlC
 Cr7lDR6eNiEtdyHdy8WAy/o94lyiasjHRdoODcETPq8hymdKhsSW4Phh9o86jt+lCxR6czF0V/A
 /5T3uIdHN/i9qzVAVHMd9/s/vfGSlH1aXEV0BQcDj1ahrfvfOksgWvu+E4WUklh0qOoP3NRCVmU
 Qd59wfasR6aPLDojPMsb8hVyYzEKmS3WEuTo54VwvzelYXMvOuKNTxhVWKuMf6ivQcjBu37+52i
 /Bby0T3nScFUUCen4ouDFaZg6+ETHaACKUPidnEOeMJSk3sjhpRh0ErWHuR5/VFVZgNyhN8uqOk
 OhmmYSpoYvozJQr7dqyPFic+CxUHZq9H8I89g4YF7ILOjfH5MtexKVFWpkObhNjgnhDq2sxyc4+
 sCUjl+EaoWEMw7GDELHxF0kusqQQfmhmlEaCQgF7a3jaYzYPuKkMIYsR/GFWFfVqiZlFX5PIgt5
 9NmS4bnoyFKnVfJV4gA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 22:21:56 +0530, Venkat Yadlapati wrote:
> Molokai (SM8845) is a Qualcomm SoC derived from Kaanapali (SM8850), found
> for example in the Motorola Signature. Its TLMM has the Kaanapali register
> layout, but 205 GPIOs instead of 217, the Kaanapali pin functions on only
> 29 pins and a GPIO to PDC wakeup map with no entry in common. With the
> Kaanapali tables a wake-capable GPIO interrupt is routed to the wrong PDC
> input and never fires, so this adds a binding and a driver of its own.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Molokai TLMM
      https://git.kernel.org/brgl/c/80320cc78e49d7d718960d0ae150fb7104c92612
[2/2] pinctrl: qcom: Add Molokai TLMM driver
      https://git.kernel.org/brgl/c/9a8c5283696715329c3397cfc7902b109fa2cc26

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
