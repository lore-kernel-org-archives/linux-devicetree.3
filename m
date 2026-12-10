Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908925;
	b=o/AFzfkODdT1BOE/70wP8Q10/73FosGYZiBWFQDftIedPD8Z42bIbWqg3em5kshuZIOS
	 UC9WWLBct1lRGDdveT2gNXym5LrQ2DM5/43Zjv6jE2GWgPl7G/vFRffhhV95FkeohlA6q
	 kOwNIgfLkMH2WlTajvkdbPalEGerddhCj9SME8GjNkRc6CQiXVMFnAdjKh5rbpBcNtEq/
	 95QF+q7ZiwVvzizs17sTGzY5ZnANMeyDd1nwrVmLoX/vTOT1qHIHovK8xvgeU7vSdsNPv
	 SePHdlSIPs863kZlE2wRFzM5Ef++pRczQ/+WPWUpkENvKrtsaqnJ3Ol6M6V3sZFWJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
	b=ar3orc2S6jYD6XvhUZuA6MLdTpmqHEHp6c0a9UdYK08SA9hlEw8XJ+lpsbU8wxocT17K
	 CLwxOaBcU+WVubZni2CVQZL9uYO8eM56X6/Gpz2I2vcaCF7tGtDHlnNaGYUA9TTnnbqvK
	 V7fdPPruGLXhAvUPWPKHik0A6WUNLBOoKcoFrlQOK+lUlh1BfKEZi6Ar6dsctlyXdcxMP
	 VTFxy8UyuuTxOkts22PtIpPVck4XxUTd8jgOULBhjHhVBKkjWb6oxX+KBq9rjCFct/E6U
	 FxuM1i+udQUYLJsKZhv7WWIxLXO5TA5TU53r1GA2su3nlrV7e/PEABgCDUUOfP/hZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZlD+I5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlgYdfH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31381606A336
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31381606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZlD+I5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlgYdfH+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJINQ2667654
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xzFKnHc0sNb72MYY1M219+
	0+CgOLDX6xySu4koGmx0w=; b=GZlD+I5aI7LW/7COGICN29belnLxpqi7bGO5+B
	FHWYDima+CrlQIxIjF5RomchtKqgS2FAGov+zCSEX7TSgIltIecvi/XaeE6BjBgZ
	zfovonFF7VzdWqVk4MDFyIbFrAtWzhk2t/X8t0YK7FVQRzb1NwLDcEcPOYuL0ddJ
	95w+ReW2S2YplgbWcLBn+p791Bf1X3MEppTKtCQjBFZ8yw9EyMmEzFQgXBmvRCcn
	+OxlOolYXt94y0uMhXHLxAQ4QvUe561GdrkG3fSI0NbzGAuNRIcj/uxadz+bhsEt
	k0wI2NSVh5FhYeMy3g5taNH8zIeukXk1iZa7nyEl6MWtwD6Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0m7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921e4a71d6cso11444856d6.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908923; x=1797513723; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
        b=UlgYdfH+9f3yNraHjiSty6Wj9ODGsthQ1uwgq9Y1OtbDXBv31/k47J/ePzxVM/HuKn
         jdVj0h0tWEDP8EH9+zIwQJYfd7BgB+4tBtF18YBEZH8WeUZ798HKlnyTb9IoX7xfrau7
         4cQIYiZZa9ryhiZbYHheGgA/wVb3clfSxW1gVE73ElRhecxnk1mb4yjizSvF/4Ip6oKG
         2w6o3zEwYwuJwW/Zr11JErlByYKNkPddJ6zGdRJTFkczasKtWTvY7xFhGQBaCwcnuiDr
         NpjSS9+WpF5vaMXBeUFNwdPxg1QBRzUJA7k+22cPfzNnILx2kxbZFc0/01r4ATWkDn4R
         9XiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908923; x=1797513723;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xzFKnHc0sNb72MYY1M219+0+CgOLDX6xySu4koGmx0w=;
        b=DsY/P7JZJ1ipTt+YjNmUNhlk0tGjwcWLP1Vh4qIyjyXUG5zOMLdl0Z3Ej+XxRBOLDg
         vgG0cCKm5NP8aJJ8sbnGJYfuWkfKsbTDtAG+D3IL4sDSKobEjQtSxCQ3aaSk7Xi1vnBL
         KaIuEiZZ4xFdzyqeHZJrVCkYUrbeJgm1zDx1MR2QtnONvcHG01uvLpy4hHdI4vPh1SIE
         1ZLB3c3BNaMvAcokFlm2tAT25VlDpI4LEi2aZWVBsUpwZkexwnoswff/qXuWWE+SO49r
         26ftRD7VGpFBYtLTtLNY1bMkAY6O7e/H+JAkSnXWNUkV8sowfdd6Q3J32PqXhxU6JHFx
         up9Q==
X-Forwarded-Encrypted: i=1; AL+hErHU1OpNEMJmEHpmKKgeM2Bbm8Vegsr9aU45stFQrsfGRh9vBVL26qCKck+vcfH/OuaH95XW7lo++vnI@vger.kernel.org
X-Gm-Message-State: APuU4Z/ncqPgbDqZzEOQ4Cp4zmrJ77XKjqPDuf/A0GCGw7hR3r2dCfno
	r9MJ6Lu5IV9XU0EU7RJ4wvWtEd45uVXJVhAEdtmnXyCBwB2uHOLcjcVlzriNh4EMfiWx7ZBugRT
	gFsu3ZH7ack6iqirnXsD2UoF9MUyNUTz7RsAUJU8U+S21NopXGaxpw32wf7h7qtVO2AqGoT6q
X-Gm-Gg: AZFdTZfQ6kNgx02V8EuraIAUuoKt4645n/Emu6lJo9+CGOZYJGyViCm0+Cae3fvniuC
	PCp1hLbIE7Irfzm0MliDy5/3UAn57BVunWyA0SluJEYEPctsgN9tbUTyhSwYmi+lHtRP/LzHqnA
	gF/DOHSaN7FHrleGmJmDRUD9lZ4UX+WB9iswEZ6UnLwIkjSjiGd707rw2zOPaLM1f3mxzaLZ29Q
	TuysGy0652k93nMR++5lhxBYO2l417JOx3IQ85sWeJ7NAucuC+Zax12cAdDA8/ybkDQWx21aj+n
	BBv3OYSLeZNzL/8Ggmb22Up7gfbiHZnqu+zU5XsIEqJPLPwDRXVwMDJimEE05upyEph5YTDtgOC
	2u23g+xr/blSKKSZujvWT4QxPqsxgxEQ/7lRkBU/s3QGHp82WQmpzrqF1EBpy+PdhiZPS15LYxX
	Oi0UHdfijRSgv7wxwBZpikG3RbbyOdLBFZ4XcqEVHTjHE3pRqmNIJ/gTLxi23ifw==
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id d75a77b69052e-55e7da3b97emr87681631cf.14.1796908922890;
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:4204:b0:55c:840:1303 with SMTP id d75a77b69052e-55e7da3b97emr87681021cf.14.1796908922341;
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: use the SLPI SMMU streams on SDM845
Date: Thu, 10 Dec 2026 15:21:55 +0200
Message-Id: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHOnGmsC/yXMyw5AMBBA0V+RWWuiE6/4FbEopox4pYNIxL8rl
 mdx7wVCjkmgCC5wdLDwMnvoMICmN3NHiltvwAhTjTpS0k55nCgZV1baxCnapM4sIfhidWT5/G5
 l9Vv2eqBmexdw3w/NgKjxbwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1597;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=txUhGAdBEPswJ0R1Yl1MQfVgU/Hgme4C7OPwyfmpP7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd110E/8RyhKse/5ual0Ebi62e3m0MjftWR/
 lPTyCWA8PKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndQAKCRCLPIo+Aiko
 1emjCACLaMX1EYNeq+o6HwhM2Q5P8lQFBYt+DQYf2oI/JJShOvOCnWQXucWOBje18Z2TsjzzKm0
 4vam7MzKmCRGIO4Hcr9zc8iSnpzJZKYrf1GInzuZ1tyTKZ71yKRD89E7QubvZl5ur7I3H7ket0e
 upyhSl/ffsJSzalNY41gjHVH0kKkB+SfA+bUnc62hFtnHBkGLh2Z3VVUUK2gQWmtU6E+nDwpcqh
 PIDFpsKLRNMemXccthmjF593jDp8dhMvCqyKeUjghaaaNyna7uLLos6bFG6HIfrHO3c1J4N93Ng
 g1mRYuOSA9Y48JUsuXUA/6uWQ62GGGIpYesaY2aLr6IGgJHs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX1+L8kFc6n3kH
 WJjgKN4JekbGDmqtNAv4IUh3OfAkKhQf6WW8uetTjBqMO5J23fVmUR8dpl750YGUn65P4PK5iKh
 NX5kW4u3YlXG4EmKdhaflSotfVGNpdK67vGiXSYr63cYAesPsW8yZnbUf4Mljto0vnkMa7Q6oIe
 vBnlcNvrfk1vxQ1Qo1N11MvIU1MTOA7Hwg4RE4sUskNKWvGd3MC+3Uph3kVLaavuuMitfW2Cm22
 k8aoD1acq18HXy7RaTwTOy9Qqr+uupOnNR8yx4QCW5BcF/eq9dvzJ1ZyZP1ThAOy9U/uvCYgpGR
 ueCcRiZbxP/KH12yYHMIffZtydV6+MOLZ1fkPIIG2xgv5KseacnwnNVhmnL1yP9FzZOsGIxKRfF
 /h7IzJ7N11IRulN11ePEy8U4lqPGvUyrPMtfLtUK84L3Rk7Q0mNjK9clRRkEQEfiM9NVFJI1hS0
 ABDfwHYk+l4iRGju7vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX8HHzaY3c1c57
 8jx3OouPakdEwGII1ACvWjiuMrII6FWb4T7MS38S1ej2ZZVyFXfbNbjzUi1QgloEPVb35Dz+ShY
 NKOtM9Hlqy1qtA1TgkpRSXaOUzvr5Bg=
X-Proofpoint-ORIG-GUID: OBwxSInm8s_uf_9y8HRGPkkvtuMJnqMJ
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1aa77c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5Eg5IiF1gLcA0WnqlsA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: OBwxSInm8s_uf_9y8HRGPkkvtuMJnqMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32 and up, like on later SoCs. Unlike the
other DSPs it does not strip those bits, so the SMMU sees them as part
of the IOVA. Patch 1 places each SLPI session's buffers inside its
session ID window on SDM845, patch 2 describes the compute banks.

The DT patch depends on the driver patch: with the new DT and an
unpatched driver, buffers are mapped below 4G while the SLPI accesses
them with the session bits set, so every translated session faults.
Please don't merge patch 2 before patch 1 has landed.

Tested on RB3 (DB845c), with each of the sessions 1-3 used separately.

---
Dmitry Baryshkov (2):
      misc: fastrpc: Place SDM845 SLPI session buffers in their SID window
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks

 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++--
 drivers/misc/fastrpc.c               | 49 ++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

