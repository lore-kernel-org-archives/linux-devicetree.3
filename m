Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618514;
	b=FEv0QqzVH4rn8W241g7/HWMz9KQxecJXoJ+Y1WBCkAz8VO46f2iji7gp1SkIDlVfDDwu
	 pMhVAd3yxQYmW61m2Mb8WdpjOrA9CF21ysFVQEYF2Ps0aphaHP2lv5ecDPqgfGXfLKwqx
	 p+XSFxHbxPhEdQt77OPRKFQ9igJCJLfxsZ4rxy16eECRNfDvBTv/mYZGYHtkSTcP0gcPp
	 1VLW2Ws03oqueO7QBltMxsjmYAg2Ev99myIga6W5sBh/Au2nazpiGIO+Z4Swfvd78sI1E
	 I2wmqoGBaBlwFGJMj8FK5+gYmJv18L+l3IqO69aIqlTwBSh+sZIGrMDlJrq7y9Aoh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
	b=HhGa518Junbq6SSfn3Xf2SzG5kz2E0+NLyRIUzXrNluNQRprshTRkm/B7fCW0DzxnEHN
	 Pq0fyxqkNynJq9Re7HNKYz//+A0dFzlm6N272WHuZnrxuSQmbutcEIEamtQmV3ETYbZXE
	 zGglpynJBU/P5D8UQFoqdFsQlWDd/0DohcYm0f8fC/H+C/1Pkyt9cbmaX8yIL8eWLKSds
	 RLwjQWAucRgQiidRw6jd0W6fA/Axc6W2raFr6Z8SU2rmG32Po63ik9694aLbbSn4bji9H
	 y83FNmAKj4kAA0KeAt+fx47D/NNuZ0fQhE+4XwIcOnQT7/77FkwgzxFVnBL9W/h3j+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B560606BF91
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 04:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B560606BF91
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746OBh2185502
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 04:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iTx4X/HU8pu
	6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=; b=Rn2F4DLHhryb0SjOGB6dojNGAtJ
	jgiRRmVzBse5CXUWc2zSFrflG1z5UepDVIBcXp6lt4GU9tHBZQLd6G9Q1UMb/xCo
	ocIHxeBMTYHy4KsXBRlv1tIFAlSQID+4M4qFQ4yXBQg3DnIsDMx2s5RF3IdQ+akd
	jQ7UGy4LQsGqzJCtPSP0dMCgS5TuHJ6uuPg5IJcJkfkNwYEG9L0yTlqRXYpQFbUI
	OMbsr8xJTO7ppkhLlpUoORXHQdGRKLcMX/KW8yvRFwaejZmz3oNJRRU4lhvC4GJJ
	H8CiSHg1HUxdrl5xzpEnTPyaISGCUN7GZMKFnOhSvwMxPwdehSBAC3Uqwxw==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtnjfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:41:52 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863475627f7so3462620a34.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 20:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618512; x=1797223312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=HQwaw3glIUxxwpeUcN7db8oNn7RskWGiyEvmwTp3cmrtwY+5t3D4TPI82JpuH5Lmfn
         oLB3lflRo0MkHZKlsvs0IlE0Cj6hTPyNl+V6QQ0hUEa/Uzvhy7iUxtK9YlVJwQh7pCkM
         YpsXD325aAD6hAGPImTzEPaelOoTgUyToIOChoJ/aE7knF8Fjrf/3j/4qQZmwQWbQUx7
         SvF+BJKWQqfUH4afbvEsW+2eZKXg9PVSEaq2JZ726EJJJLjFgP2/ORX/srVgaBJH56Xs
         NUp88Fnm+OvQBF3G+9YGSwMlExpkz7GaZMXgilLJv8Nm8t5G0VBrMrJYM7+duKrF1Lly
         yx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618512; x=1797223312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=o6g89ITMYb0S/0PCb+422WHEKhGW0n9zwnQWXTvj2n1D4Wx/qUlmpvvxVMCguxpP6P
         JJQ0hNMIJIF3xw9qa92/5o78PBvSbjzrDfS7v4V7hGvfGxu+SYF3NZXLW3h1JVfAqrW0
         9kyRQ5pSUDjVgjXFf1pVt7rEoHzMRYwTRvKunIQAm/HlJ/F4VyOlunXqGxGzcYseSDq3
         CoBncBvZK8ylv5wMJaGcIDrhpPnBhusKNF6I+WW58cTid5F8qzmLGEoRx8mVjUBuWeIQ
         lLD1xc2XnQqw1rGnwPDvVnCqHY2WPb5bNhSgsG/w74FsJ1h18/Ibcei8tBklsA2u+ECz
         1VXg==
X-Forwarded-Encrypted: i=1; AL+hErFkmiy1wPsrX+B7SSN8KYhuz1nA7NHvQjhUAdFz5faPlL0Fp+nCyIXYbQv6vacktsZ00diXnuA+nlGB@vger.kernel.org
X-Gm-Message-State: APuU4Z/4QVCIc4N82Zk2Tont6j5hZLw/xaFlTHjNyet6d+711hJlqoKl
	dD0DD7N4q6UAFA5jvJ+cMN4CGNkARQdPsoj6I8lJJbSGver5ykQwBjG1hW1o4hHEp5kC2bAFvEq
	46W6Q3kLAlUHOPRQbriq3uHDJrlrQ1rH15yPRLqA+YBp9mGx1Bsud3dTJGFFwxgt+
X-Gm-Gg: AZFdTZfifgk5gO51ht7STv2Zlp9Z6m/P9z08jFoWV4nU82sHL9suifLtiU4sU2LLUYE
	eWq7fhZOJwFfa2KAcufb/qNl/oTtC2mp77miX8NHgBZqnYex3voZXboN1vq7SqAaQXQUk+5yHal
	4Rpbh7QpVNC+qG1VwrFLBWcs+uasr5sWu0rZ42cpXzhpwbc9TIVZ0dZE0v9oRj0EHcRoxWF6/rt
	XjtigcTqE1+hYH94vgIrNjMbH5rWEumP5W/XP1yK1FZsL5nhDylsXNekVGDEXkZsOdDjcoYWvsw
	vptuQ6HRaOucuT14Tw+IZSp3D+Pu/xcwEZ/SFlZUZbeaaDgLuhQOlCuNPY0uFi9W3UXB9oM9yOH
	P34fxlsWHF0we7jGTaFXMWLUxmwJv6+Gr3uhoouvMA+gJCDr0B/C7AIeNZPtgwJYNdMdXNF5oL/
	X+Hor1bsz9VldLpSwP5rEPm+xlYJg=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575692a34.4.1796618512256;
        Sun, 06 Dec 2026 20:41:52 -0800 (PST)
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575684a34.4.1796618511873;
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 5/5] usb: misc: qcom_eud: fix virtual attach/detach event handling
Date: Sun,  6 Dec 2026 20:41:29 -0800
Message-Id: <20261207044129.1730979-6-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX3QIKtsF7D5T2
 YVbCrQtRnxoanQYEBg43qr6THS+2K/VgO/mJFxklZwedm6+BB+ngcljO0DDVabTPtd7FIh3SWEg
 AJWTuWDkK29cM0iiXEPEuzCEVjU2lx80XsunoM5xZ10Ue4FrrTEVXcWP29JndiWxUzfTWNKDF5Z
 HReC8aR+4iUXtsyVRYTKjGD4i/rpRzrWilHIvVGBW9mSgnIk5766PunCQ+1a08R2/pur58V7yEZ
 ng36qKlMtlZ2D/MeUKhfqWLElopzqqFv10blnk6Iykasr4HjuUi1nBuUbq+tk7wiUIF62KYozTv
 ZzdDX1zuDfdvr2JNmJYCG/476mhBMBttahsP2LjrIK82uHmLIHCWkP9FZpubLC8LrweJ09wfaig
 nnrUvyAmlw81AHafHuhOO+NL2fZmCG+bHR0VhOR6sPrhJlfS7zvJhtqsKdbARODYpe8ySKboi4H
 0742chdKxFwcW2BVlDQ==
X-Proofpoint-GUID: uwoHjT90i7_Z--4Pbte2kBXvUoNYW57-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX7OtBkYCRWN40
 aqAHtIyTmuYjPQXbf83RZC59mZeOgmHZtaUcRe4DZSshmTmwEpw7iImKoeRJt5nRCZ2bhea034a
 BQJyl5JO5m75thdr0+FtWlud41hMNBg=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b163911 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=dOwNoGVJVf10FbPJOZQA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: uwoHjT90i7_Z--4Pbte2kBXvUoNYW57-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD provides virtual USB attach/detach events to simulate cable
plug/unplug while maintaining the physical debug connection. However,
the current implementation incorrectly sets the USB role to HOST on
virtual detach, which doesn't represent the disconnected state.

Fix the virtual detach handling by setting the USB role to NONE
instead of HOST, correctly representing the disconnected state.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 2e2cf8b48464..b0aa55584fe9 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -333,10 +333,26 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	path = chip->paths[chip->port_idx];
 
 	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		/*
+		 * EUD virtual attach/detach event handling for low power debugging:
+		 *
+		 * When EUD is enabled in debug mode, the device remains physically
+		 * connected to the PC throughout the debug session, keeping the USB
+		 * controller active. This prevents testing of low power scenarios that
+		 * require USB disconnection.
+		 *
+		 * EUD solves this by providing virtual USB attach/detach events while
+		 * maintaining the physical connection. These events are triggered from
+		 * the Host PC via the enumerated EUD control interface and delivered
+		 * to the EUD driver as interrupts.
+		 *
+		 * These notifications are forwarded to the USB controller through role
+		 * switch framework.
+		 */
 		if (chip->usb_attached)
 			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 		else
-			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_NONE);
 		if (ret)
 			dev_err(chip->dev, "failed to set role switch\n");
 	}
-- 
2.34.1

