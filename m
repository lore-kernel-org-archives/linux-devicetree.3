Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118787;
	b=OOx6CcksGn/3bv2mxXTV5zzk5/MRrq2upHxt+VQcJgsqg9gbGoXpTaMVDxg9iANJ3Kw6
	 vYSQfghh7HRZ800L8gy7aQyacRa5EMsiaecufhEQo/Rrg7lRUqQ7hUM6w1W48Mk1P/cFX
	 LVRUSmywIYK0KGdn0v0ubhG6QwpitBLmd22Om6KmQLis+3rqpsINI/tlm5GNXLXkwi6Nz
	 gnDK5FzDuhZoLkLNs5MH7z51twH84a4Is9Zm0TMSCMHmwgVKqhrLJEFcDaesbjeMRl94a
	 /294jtJzqtERUYHZgslDpJ/teOF7QLRcYMDrhNTVgIWobFuUDjYGQrzq97s5vjYQZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
	b=LDCeRh74m86/miggD38S3yVCvHJGBmqx98BVKaCbG0jwhQ6izdvbceEVpQm1FkEUmQTf
	 1o448f+l5el3phOwPwA1fxQeimr7I7u5mIV1WPbwJei8qjfyrlNNi75ncrAnGF5YxTsr1
	 4EcdWy6wjI1QzJEHsc398BgDXjDduYnGBlgYfkzioy9aSDujtPXJGCj5XBMxNVcbgnGfO
	 ZYVMTIBAVm1IcHQRm9v34MW3TREa1a9G3rSt0mCxMScP6rDrgmsADLQXCs47YgGcYRzq8
	 trXZeeJ173D9KPmE5fwoiYqfYAhf4Whvn9FGj6TbTc7bZ5AB/eu5iH/O33KFrO47nvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XlTa/ysM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/ZX/2VP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33558606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33558606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XlTa/ysM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/ZX/2VP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3aal2481242
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CyyzEDqa9/VqdsYZAQy/C1
	Hsb3NNtLg1Q7q+3S4lVk8=; b=XlTa/ysM7xFeLgJw0M2OtRC6mr9hrMLUPipB1D
	99t+J+OOP/4ZEvyvr4p1/h+2jm9cJwOGeWNEftNiLW0C8FvyPkxXk/PRjyUsT8rU
	VosBm+8pCsPfwHmfALjvFvElwqskrRKicjniINd6CuYONqdaqkj9cV7bOcy6YfSE
	RwvtH84fIhwSbKpFP64216sXQlHBUEyH030n8qnXquMnRBOuG35IyWbpeb6H+82i
	eBkwbaaiSD6uWy7kkw7JphjEzJNxYpNtK/4dXv6hlskn4oNGEKL/Q786EA8v2OVS
	gTsvsjWWDinFYYilHzK23KQJvHHpypKA9gAeaxdPCzJkOQcg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpda79h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so1211031a91.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118785; x=1798723585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=C/ZX/2VPzFpqIUroXVgw62L251Ceid3tSzCwvELiEcPP5SfNmEByNHZSJNJVZqdIPL
         geZoPzPSVJFA78X0tFq+ZguVevJ1OA48DcuBnnKQSq4zIFzOuIOR1yCZ1PHFgahCUtJd
         CK4iZDH8ViqOq5f4WfwGvzOrkY9KjG8m2rIW3v6eG74zgrIJhLFVaFPdKg1NPT/OJGoq
         ZWYylR3y+JldYkmkC5mS2dwoRpbeWPiJWpg0DFZ60sYDqeKgIheY+n7ezVJVRmQkKNbj
         2qQA1qoBIsKx1shXwfxTFW3oAZsfgVRhsyeBlMnwwUt9Bn49FGCOD9N9hX+duNh3KHkN
         NWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118785; x=1798723585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=h1CRkTQguWqvgN+rVIbUGjpW9XSYeXx5J4dW1Jk0gA7LgkTCnMpbSBbr9GReJTFRSM
         WhKp4fMaOSzDKvkqpNYxc2tjoeX1Zunv23qa6i7H+m/WoqQ0M/qitZshr7YLW/uBZ+Pn
         OsnzlExRFFgiQhBy1AjhzIJJ6yrEjwlG6urM5HmzxtJcfavPKED2l4bLVDATqpHjbJuY
         1BPnreImy7mv1ivzvEX3//V9YZP4E62zvq1EodXj7ib03CKYepjCfJJVpQ3llX5muGRu
         K5R8wmE2bSmUyAM3maeTdIpzKNS0xZrWCvhEz+NavoQCpmOJzb0rl8g3R2dQk1RTg7zb
         I86g==
X-Forwarded-Encrypted: i=1; AL+hErEm0PnzgSAUMkR9NyptDDDzOCVHMwbP7NqhXjjar+pw3fQc3JI+jWKEMvLlMZWhaOPJB4ZWzssrbOzl@vger.kernel.org
X-Gm-Message-State: AB4q+uEiA+Uieur2TLsM7nnieHy4Qm/jXJpM08jUVQPHR57nZrWH8B7A
	/Wh45ZqjHAWHepGUhJIyaZ+xUdX5VSYcB8WhSZWZpEVfw5cqGk+9IhnHxIO+kDAojTEXW3c+Rvm
	e8lILZF5FCNSoijLEaxfz3sq24AoHpojOI8z4gu5fq53OWjROtOucBV3vZEzOd4VkUxDdQiiU
X-Gm-Gg: AZFdTZfDwmzpgyLB7P9Kva39GzLj8VQPh7NXV/MGgcoU4Z8O5yz4FgESb+4Tlw/GRN2
	zhRLCtOD4aYEa1gALFkHuumib7n3y8QqbMgcjBXK6ppkcJfA99zvCkHSe0Stp+Gp+elvR+phvpB
	l8X9nv3Ohpiaj0L1AfSgJZs/OViEjPpbJgr+ZxbS0vKHHTo3wrMu61VpfqS0siLJXUG45RoEEZX
	RiDDVZTJhIqOd6k8QErj0hRkxH1GgX48mgQoHx8SsOrIlZ1BB3QI8wu06V9/D1AEz/SYuabErb1
	sTfCrDuWlmZcDSUSQfTtexWuX8wVb4dwST/DMtirYTLfhfODfroKf9gjcE0sRJocE1Qu2LZDL8P
	WCZd+eQ6zpCPHdEJoJcqxAbrt9PW1gkCAyVq9Q+avj4ji2X1K0rc3DJelqb0Fc2/GKtzEcrkc+p
	9IcYLh4qMAFcyXGSF3gWnDl4hBRmwkg6HIqqLkeSP3h7W1sNAWdTnuBLhRaIovYGcEkI+8yPg0f
	lJjjzCVJw==
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383396a91.34.1798118784509;
        Thu, 24 Dec 2026 05:26:24 -0800 (PST)
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383371a91.34.1798118783883;
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Subject: [PATCH RFC 0/4] mailbox: qcom-cpucp: support multiple regions
Date: Thu, 24 Dec 2026 18:55:50 +0530
Message-Id: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF4dLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3dyk/ApdA8tEw9REkzQjY1MTJaDSgqLUtMwKsDHRSkFuzkqxEMH
 i0qSs1OQSkAFKtbUAbHx6zm0AAAA=
X-Change-ID: 20261126-mbox-09a1ea4f2354
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=3445;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=od1EPeFyKwPHSzTIzKI1R8meiGV89X5EbJefGneps+E=;
 b=QwCZqVNecZFIT5sxU1OfG9b7k2LtA/p83/qDpQmKbd0XHs2zmggbyVyxxGas1u0qEXgXGauAp
 v+tie0A55JaDz8+ruq23Ipjl1u2w1Pp5wbvJj3hHFmXrV2uDpyvOF/1
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-ORIG-GUID: Al2O403178geNVKFtJAZ9t0-fsVQ8Vil
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX74U/W8w1eSr+
 5Wk/1Rl73EtPOVaK7sBe6EFh3MCdpG0U2waD4P8vw0gq7Lth1g3XThRPIl/ORII2AntsNhw+EDx
 4C2NjaXFrPEczID10cKaVCHGuxS9hUn3jRYvSKNnL6qGIhyF3RwU+1+6DxBIG3YnYmhALselwAm
 NKF9zoSl/9mgD8yQAyQdfSk5pVdLsSipJcDmg3U+QWRjMKeQwi50Yx+q6uqWCJtVWSAnm3bJadQ
 IS7GZ1u7wiuRqdxCGy9y+oCoZuVkwBIzRyLOAHXTdkLXOohqDpLkX+vOXLB/0CDWYtXFQzkjuyO
 V0znVkb9BLq8IpXkNZYKqhVKWQXVnp4rEDI6mKRod0+D4gMEL6fmlNdRIxA8/QuIJOfw26s6oYS
 mkJ6/u6RcqVv4lxSVOPjAC9fKwp8fGd4/77RmhXUro8b8NIlezcIwqn1UkVj9NzHlTglyqFj4yG
 s3M3B96VGV6v9Ch79mQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d1d81 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XmA_So0b5NJ8bRjr9t4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX00FG9biGRZIb
 7xMzQDNY9sHSJ8och603eP+oNTiO+mNYOfyuBPV0kfotTuwfjOGxvTPX2IzZ5TES+LkaAEoWpvQ
 0G+/35KrtYPmNWO56Ynh6rfCbHJFfWQ=
X-Proofpoint-GUID: Al2O403178geNVKFtJAZ9t0-fsVQ8Vil
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Hey guys, this RFC series extends Qualcomm's CPUCP driver (qcom-cpucp-mbox).

The existing qcom-cpucp-mbox driver supports 1 RX and 1 TX region,
but the hardware supports multiple regions for both.

This series extends the driver, adds support for multiple TX regions,
and allows for sharing a single RX region. (Note: this series doesnt 
implement arbitrary RX/TX region, it only implements shared RX region and
7 number of TX regions, doing arbitrary regions for both RX and TX would 
require significant reworking. Also note, I choose 7 as a driver unenforced
upperbound just to get dt-validate to play nice)

The additions are backwards compatible, the #mbox-cells: 1 property is
retained, in the new driver, the cell value now encodes both the desired
channel and the desired region as opposed to just the channel.
The lower 8 bits of the cell value describes the desired channel and the
rest describes the region. For example:
    mbox: mailbox@xyz {
        compatible = "qcom,x1e80100-cpucp-mbox";
        reg = <0x0 rx 0 0x8000>, 
              <0x0 tx0 0 0x8000>,
              <0x0 tx1 0 0x8000>;
        interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
        #mbox-cells = <1>;
    };
    mbox_client: mbox_client@abc {
    	mboxes = <&mbox QCOM_CPUCP_MBOX_CHAN(1, 3)>,
    		 <&mbox QCOM_CPUCP_MBOX_CHAN(1, 2)>;
    };

where QCOM_CPUCP_MBOX_CHAN is, 
    #define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
    #define QCOM_CPUCP_MBOX_REGION_SHIFT		8
    #define QCOM_CPUCP_MBOX_CHAN(region, channel) \
    	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))

A competing/alternative way to implement this would be to set #mbox-cells: 2.
The first index could be interpreted as region and the second index
would be interpreted as the channel.
To retain backwards compatibility, we could check if #mbox-cells: 1, then
assume the region as 0 ie the first TX region.

The series:
1. Updates the CPUCP mailbox bindings for this representation.
2. Adds a DT-binding helper for the new encoding.
3. Extends the driver to register and manage the shared RX and multiple
   TX regions.
4. Updates existing mbox clients to use new representation.

Boot tested on glymur qcb.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
Sivansh Gupta (4):
      dt-bindings: mailbox: qcom,cpucp-mbox: support multiple regions
      dt-bindings: mailbox: qcom-cpucp: add channel and region encoding macro
      mailbox: qcom-cpucp: support multiple regions
      arm64: dts: qcom: update SCMI to use new mailbox encoding

 .../bindings/mailbox/qcom,cpucp-mbox.yaml          |   8 +-
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   4 +-
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |   4 +-
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   4 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   4 +-
 arch/arm64/boot/dts/qcom/nord.dtsi                 |   7 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |   4 +-
 drivers/mailbox/qcom-cpucp-mbox.c                  | 277 +++++++++++++++------
 include/dt-bindings/mailbox/qcom-cpucp.h           |  11 +
 10 files changed, 235 insertions(+), 89 deletions(-)
---
base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
change-id: 20261126-mbox-09a1ea4f2354

Best regards,
--  
Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

