Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618496;
	b=xYqfR9+jgp3WuKRxGOFNZbzisVqUcE+xhcO+1be5XCNpMBVGkDKmr52fFXsuEm4dJJ4/
	 eULlcxagIouw/QB6xx+JkoCJ7RYe63uJgzCZI81IU3d71bsI5IG6QHpqvhgTx+wcEbIgh
	 oKti3Z5T57j8G3b3JEyXvoO15dxYiVCnBtfnOooOvqTmOjuPXyyNnL/0EaArw+jHgchRG
	 83FJ91aEXILFePjhfuzVVuRbyMcbbPdLP1QN1Cyn92aAKcXgctdxniRjPGpr0IctSVrzi
	 wMFsKQtgxQbeGFJCJlM+wsrSrm6/4XPnXIMSvjjU7iwe6zMf2oq3VQHgFACS4DPjaRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
	b=HFwPeXHdq/cJZ3B1sk48irPwHGUKzvtnvE6wgSXnVLV6m7WJSda2k7Rw83gfyQQ+8k4r
	 Jr0k9yLcLpvw/C1q8QLEzHMAPr+DmPcYnyRQjmqMy7kPgfZvXAHqnP89P3OQz8ZKTouD7
	 jfKa8PiVdzyIh6m0XQ1lFuF/RSSmfzDA8JOWKxEHVbMqd4w8BZafoIcrqX/tROEzE0rSd
	 NAU1Yd46ECIz8yKlNQbvVmSCS1vnWAAbh5RQ3tVf+TbDY9T5MzjafXpJC328apq9bXkw5
	 f12HVkctqmFKAADA/EoG8HYuc3IMclU1Wy84LrIipgXZ+/b8EjL2HwIBk4G3KKEVDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckbwsrkC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dv3fLJBy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB26660A2617
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB26660A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckbwsrkC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dv3fLJBy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746T3V3297319
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 04:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UkQeQHMxbZg8evQFlgQ/zP
	TQlSA3guW+jJTEX3ToI5A=; b=ckbwsrkCS3M0oEeqD8nu7CVKxAHirkp+P/uLY0
	6sx9TNIlh1g6bSbBDLWAoHSa9d0sHaTs6142oZhhOPjtcoBPegtOelOZiOdQx/I5
	ds4inbDnHMYePAYQvHJVC1yDZiufaNg9Z4bvETG8siNUde2lb5mUgcdJflJaswZN
	I78iZvWZ3r0iiFq4yq5aaHjLM3frkQ1ANVmt+4HiLRW4D6IjjkujihGq2baZByqd
	C46MkjYrN4DXSr4bvpcLWhGOpxya84LqQAj7V2lFpSx6APfE3kkhcPPek/5isUmp
	Ia46P7FSDJJ8nwJXk2K6V2JK2WSj9g2ibUkkVewWR2p/HNhA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwjy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:41:34 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86303784a96so2942031a34.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 20:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618494; x=1797223294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
        b=Dv3fLJByMPWX04NZjkjlVmZQWi/nshH3c5zpve1t3tdClZdwbKekfvzCAx7E0uCkFW
         nryTxfWcZbUClqk2/5UIcJVUr+s6uvuuZzVp+QIPrTqjASl60RM9j++CzertK6sCyEsk
         gPk5XhjAxpkDxcPQ37WJJyYRsCVQbaKSkVtUkJ4q1G53WiUgw/oQIrLFfz2g8aUsHZfs
         WwOdWBa2DzTZvB6qreuJTcC+ZFOMckwKS5BRCET+yQGw6vHHia9DWl3bg+tLa4fHZoBl
         vR/Hca1oxgKin68mqYdJz3TDGPKU3eo3r72PEh9w6J6J9HDu6vGboSCpJs6yuth/jzxR
         tQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618494; x=1797223294;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
        b=qTaUXsgJBK2tQmNUG8Vut0OtNu6EUr5B+CsQ5nbj7NhUEGf0c/+mPm7KcnrOALsA6+
         EapJDB5Cqq6MYEn9qjH+EwfK7D50/w/0sS1onxDtmKX3TFX8WH07LaeB2IWNm0mx8AvC
         ADgVblYSeIjGJM+dawEeIpTT7Nmzpd+Zt8cBdT72Cgjgn+AOpYjaJd5uKdEYntNk39R7
         JtqNSZKshOW1gASORfEPzjT1SL1fOUZgC6WhPyZ64z/R8wTBByXoLhy84N3zs7TheHtB
         R7Iym+MQ/4bIdTnq6jKq08khj7Hf72iufk6cfH5XcNiFcMd0I4B0rFpkZtIIM8FZdqxD
         c/hg==
X-Forwarded-Encrypted: i=1; AL+hErHeyjRmu4Lpe2zDmaLO0MQJ5hmh+IG7nL+UaI0JJBZpy9p7RmoAJy2vvFABR6eF2A6JTpTUeWRUKNjc@vger.kernel.org
X-Gm-Message-State: APuU4Z9/DhS6JYcwONPF2BoU44g5amh1epbtL3cKZ2oNDV3+S+TI9BQu
	HVRkqDyw/XnOPuc21mBg2iKaDsQITQMcsnEF20cnjrKDFZvl6OVOCbJPmBhNf1VKot5Taj/Nan+
	1fTo8/NA3glBwzwYDTzQQi2Cx63X03H6MEWGyQZKTnm/uY8me64nEXS2TIb5esyDT
X-Gm-Gg: AZFdTZf4R9N7VX5hbNZMewmUYhBXzhZ1SyMKkn+gqQWepHKUzKcB47OM5sKmnztSvcN
	9YLw2XoFFnA7qT+ca+KNRWd778/Juf5ZV5PoT10cruAq3Q/3nGe3KjCEwUffED7D1MNk2U0yb0I
	9XURm3uQe6NoYALSDIMtpdcQBSI5uIQtnB2TgWRf5TjAN0A/dfJX2IymvnrRY75FKNc/MVvincK
	u4u2DqhKQDNBllLA/oRt/vF1BeS/URZysQs9qxjrZFxm692I4PKQdcpCGwt/IBFYbkiCpYref6a
	CD8iRkWhFqBP4gELCe7o05TNnPs+1nFAtYSg/ES7n2866DKT5wuIzOZLlOZWOHN7taXkcSRf2XV
	B7bchWyPr1EK3FNLmGGHosZv52KDXSkKpkXs77aiEAh7FDQOpjDZVQu7x8rtIbPhVX0YlVRMuFL
	svU4GHyjmTF14OdjTaG1Ov0bzeNRc=
X-Received: by 2002:a05:6830:2b0f:b0:862:cfd7:747 with SMTP id 46e09a7af769-863f89105a9mr10133435a34.2.1796618493832;
        Sun, 06 Dec 2026 20:41:33 -0800 (PST)
X-Received: by 2002:a05:6830:2b0f:b0:862:cfd7:747 with SMTP id 46e09a7af769-863f89105a9mr10133426a34.2.1796618493357;
        Sun, 06 Dec 2026 20:41:33 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:32 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>
Subject: [PATCH v11 0/5] Improve Qualcomm EUD driver and platform support
Date: Sun,  6 Dec 2026 20:41:24 -0800
Message-Id: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Mggr-7DsLKoV06fWIC8bYG_u5mF-dQvH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX00vZq1yUkMeq
 vbWfgxthaqkJGlnXC8G6VJ2F5jtw54roxotwz1Bz1n++clUeB4FbDH34X1epqO1GXvuew/MVCJ6
 M6w3aOx2IfvHSNpZOWMgwaWvWO/2LbQ=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1638fe cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ERjYtZ5AUgAkmTk4-g4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX0hgXlPOqjrU7
 XQOa1Xaw/peP2Lzwcmwk5CYqxBl76BGhaJcLZj+ORL/xolAYJS+9ZKYxXSH5WW8yQjsAmXFy7jM
 2cOVG5vMk3fE5ZDvLx7qURQsmMhdtF1UHE7XJFCfzsBdTR7CllyGWD94fgmHq8fZzOnRgj6mzOz
 CwhMqE17TkAzKCjMDwt/es7CB6GkDYgM5kxNfVyOx0IU9sTiHYBnJ0WbcgjAhj5t557O4GkGy1D
 /Vq5QQs0Ylbn3/Gl13LxDKNn+ZJzx3kovj39O9Syulmx/X6xxKzvZ9aCccYfOnD8mzD7SyygJUO
 mDoDftNLrCo1IteG6MdDYB2SOk+0vk7crBhC1vKsawVvN2L81YdDoLczQR9xaEoJ1/VyrUubryF
 ZqCWBPRs91KsToittRrJvoX6S3Aw2iT6igPLzENo4MFq8rUUbT2/HEDkUCWX75BobQwAmxO+XVy
 L3uQ9djnXQwtMWs9snw==
X-Proofpoint-ORIG-GUID: Mggr-7DsLKoV06fWIC8bYG_u5mF-dQvH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

The Embedded USB Debugger (EUD) is a High-Speed USB on-chip hub that
provides debug and trace capabilities on Qualcomm platforms. The current
EUD driver, however, lacks essential hardware resources such as PHY
references and support for multi-port configurations. This series addresses
those gaps and introduces the necessary changes to enable EUD support on
Qualcomm targets.

Below is a high-level block diagram showing the EUD and its connections.


			              EUD Block
 	                   +------------------------------+  
			   |                              |
[Conn-0]-->[USB2PHY-0]---->|-------- Path 0 --------------|-->[USBCtrl-0]
			   |                              |  
[Conn-1]-->[USB2PHY-1]---->|-------- Path 1 --------------|-->[USBCtrl-1]
			   |                              |
			   |      +------------------+    |
			   |      |  EUD Debug Hub   |    |
			   |      +------------------+    |
			   +------------------------------+

The series has been validated on the Qualcomm Dragonwing Q6 platform
(RB3 Gen2 board), confirming successful OpenOCD connectivity to the EUD
interface. For detailed usage instructions, refer to Qualcomm’s Linux
kernel debugging guide:
https://docs.qualcomm.com/bundle/publicresource/topics/80-70020-12/debugging_linux_kernel.html#debug-using-openocd

Testing feedback:
 - Konrad Dybcio reported running a slightly modified version of this
   series on Agatti with no obvious issues:
   https://lore.kernel.org/all/8d4f10ef-602c-4e1e-9711-443a5f3fa7f3@oss.qualcomm.com/

Regards,
Elson

---
Changes in v11:
 - Rebased on top of usb-testing tip. Patches 1-2 of v10 are already
   merged, so they are dropped from this series.
 - [Patch 0001] Power off the PHY if the tcsr_check write fails in
   enable_eud().
 - No other functional changes. The remaining differences are rebase
   context only.
 - Link to v10: https://lore.kernel.org/all/20261123182847.143892-1-elson.serrao@oss.qualcomm.com/

Changes in v10:
  - Separated the DT patch from the v9 series. This version contains
    patches 1-7 only. Patch 8 (the DT patch) will be sent separately.
  - Link to v9: https://lore.kernel.org/all/20260929213513.2401005-1-elson.serrao@oss.qualcomm.com/

Changes in v9:
 - [Patch 0002] Initialize port_idx from the hardware EUD_REG_PORT_SEL
   register in probe(sashiko bot).
 - [Patch 0003] Fall back to primary if the hardware-selected port has no
   matching devicetree path.
 - [Patch 0004] Add missing of_node_get()/of_node_put() to keep the fwnode
   valid for the lifetime of the registered role switch (sashiko bot).
 - [Patch 0006] Avoid mixing goto with guard(mutex) per convention (sashiko bot)
 - [Patch 0008] Reorder eud_con label references alphabetically(Konrad)
   and extend this routing to newly added sm7325-xiaomi-lisa board file.
 - Link to v8: https://lore.kernel.org/all/20260912225301.3396556-1-elson.serrao@oss.qualcomm.com/

Changes in v8:
 - [Patch 0001] Require '#address-cells' and '#size-cells' for eud-path
   nodes to address Sashiko bot feedback. 
 - [Patch 0004] Set path->curr_role before forwarding the role request to
   the controller, as it reflects EUD's view of the role rather than the
   controller's outcome. This also addresses Sashiko feedback regarding
   EUD hardware potentially remaining enabled when the controller fails
   to complete the role switch. 
 - [Patch 0006] Acquire the lock in different execution paths to avoid
   potential races.
 - Link to v7: https://lore.kernel.org/all/20260831030147.1500616-1-elson.serrao@oss.qualcomm.com/

Changes in v7:
 - [Patch 0001] Explicitly disallow the legacy ports representation for
   SM8350, as pointed out by sashiko bot.
 - [Patch 0004] Simplify fixed-role handling by relying on dr_mode directly
   instead of an indirect USB_ROLE_NONE check (Konrad).
 - [Patch 0008] Squash the Kodiak EUD board endpoint remap into this patch,
   as applying it separately leaves the OF graph bidirectionality broken.
 - Link to v6: https://lore.kernel.org/all/20260811213610.2956147-1-elson.serrao@oss.qualcomm.com/

Changes in v6:
 - [Patch 0001] Fix oneOf schema to properly enforce mutual exclusivity
   between 'ports' and 'eud-path@N' (sashiko-bot).
 - [Patch 0009] Extend the eud_con remote-endpoint fix to
   sm7325-motorola-dubai-common.dtsi and sm7325-xiaomi-taoyao.dts to fix
   "not bidirectional" DT graph warning.
 - Link to v5: https://lore.kernel.org/all/20260803031534.2942628-1-elson.serrao@oss.qualcomm.com/

Changes in v5:
 - [Patch 0001] Add a compatible for a SoC that supports EUD over two
   ports, restrict paths based on SoC hardware, and improve the commit
   message [Krzysztof/Dmitry]
 - [Patch 0002/0003] Document error codes in ABI doc.
 - [Patch 0004] Zero-initialize the USB role switch descriptor [Peter].
   Add a dr_mode check to handle cases where the USB controller
   operates in a fixed role without role-switch support (based on
   internal testing).
 - [Patch 0006] Drop eud_disabled_for_host flag and control EUD based on
   device role entry/exit [Peter]. Allow EUD to be powered on only in
   device role and defer enablement in other roles until the port
   switches to device role.
 - Link to v4: https://lore.kernel.org/all/20260501170635.2641748-1-elson.serrao@oss.qualcomm.com/

Changes in v4:
- [Patch 0001] Restructure the flattened ports representation to a child-node
  based model.
  - Preserve the top-level 'ports' property and add per-path child nodes,
    so that each role-switch path is described using its own OF graph.
    (Dmitry).
  - Link to the discussion leading to this design decision:
    https://lore.kernel.org/all/20260324172916.804229-1-elson.serrao@oss.qualcomm.com/
- [Patch 0002] Use explicit port names when selecting the active EUD
  port (Greg)
- [Patch 0003] Use a scoped iterator when looping over child nodes and
  drop redundant EUD path validation checks (Konrad). Preserve support
  for the legacy top-level ports description.
- [Patch 0004] Register role switch per path and forward the role switch
  notifications to the USB controller.
- [Patch 0006]  Add host mode co-ordination based on the role changes as
  per the new design and drop the custom API that was used to get role
  notifications.
- [Patch 0008] Described the UTMI path as a child node with role switch
  capability.
- Link to v3: https://lore.kernel.org/all/20260309203337.803986-1-elson.serrao@oss.qualcomm.com/

Changes in RFC v3:
- Replaced the per-path (eud-path@N) model with a flattened ports
  representation based on the feedback.
- Added port@2 and port@3 to support dual-port configurations.
- Removed the EUD-local 'phys' and 'usb-role-switch' properties since PHY
  and role-switch information is obtained from walking the OF graph.
- Updated PHY discovery logic by fetching the PHY from the controller
  node/fwnode, and exported a new API for the controller to report role
  changes. The dwc3-qcom driver now uses this API to notify EUD on role
  transitions.
- Updated the DTS structure by moving the EUD-to-controller port mapping
  into the base SoC DTSI, enabling EUD by default, and adjusting all board
  DTS files accordingly, including adding the usb-role-switch provider
  link on connector nodes.
- Link to v2: https://lore.kernel.org/all/20260126233830.2193816-1-elson.serrao@oss.qualcomm.com/

Changes in v2:
- Improved commit message of patch 0001 and 0003 with historical context
  on why EUD worked without PHY references on single-path systems.
  Expanded the usb-role-switch property description in the bindings file.
- Link to v1: https://lore.kernel.org/all/20260116232106.2234978-1-elson.serrao@oss.qualcomm.com/
---

Elson Serrao (5):
  usb: misc: qcom_eud: add per-path High-Speed PHY control
  usb: misc: qcom_eud: add per-path role switch support
  usb: misc: qcom_eud: improve enable_store API
  usb: misc: qcom_eud: add role-based EUD control
  usb: misc: qcom_eud: fix virtual attach/detach event handling

 Documentation/ABI/testing/sysfs-driver-eud |   3 +-
 drivers/usb/misc/qcom_eud.c                | 330 +++++++++++++++++++--
 2 files changed, 304 insertions(+), 29 deletions(-)

-- 
2.34.1

