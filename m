Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483810;
	b=kVudjZMBnKGfwYLZnmaisUgfcj6Gj6S7GFx9TyoQ732bIi0p1QhaNERGtq5Qt7ycKNfV
	 uuqY6rTKJHXbuYNEoYg0e/DT2IWfe4rb01Bpf6nHc2Ao/bS5Z9bNzfUQa2YJ7w/ZN1uoO
	 KfqfmJfzgri+KkVcP/bChZRpCVTSMer//IcP/lY4RgkvvG9OJC6DFSKb/corBq+8xL8E7
	 MFjCggVn9uJcuhvyGxjFZ4iZzv09txKwDXG77A+mgCc1KSN05icpqqW5B6ccXx4R15f5H
	 K2ASrr4t8uIi0QfLjr6Lnof+D9rgck6Aewoft56gorYonpKbh4cyleJMNSdjvUDZQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
	b=LT39Qe6xbFRFqArHLkCVeh+aULsBWYbzkXmiNTFdMZBtH4/y8fgO55di6imlwLskc8XG
	 volbAbLA2x+Eq0ErKLJBU7oqMonnpjDyWtfksuVuLQPo2+fAX5ZJb1dD4IBA3L5qpvM3m
	 hrVh8eOuIfCKhQk0SYtH60+RFzKoSBjsAV0BAMSyTZvW1SHo7z3b4hZa4lWGO1R+jYrQN
	 Yfl7S7IpqsCRzIHFER3lD7EMkxYo5Mapar1DMUahkCgWIeI+JD+rzyPkl52n2YzCrlz+y
	 hJpPHXfzDbn3fX8emfH825iX/l3zNqSEvyywegcKeIWXNAisrSZ+O0IcjglqFQOJ+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30566606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30566606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso7693708c88.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483809; x=1799088609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=ui7xckeUbF+7eqlwr4A2y5i212KBXiPN8d9Mi408Xc/EcW0EP8I5QoJaUCzjLUihQZ
         bwciV1UEZfB6177JSi+MZAVOsw3Zm/0hypLYEPkFAUfdDe37+QHFRLNpTb2yO90NuNLC
         ZxQN1areBSocCuIjFHvX5mCXrtr8PkQyhjc2jr74v19WOH4Ro9d02/IO/JADI2/SJS8f
         nhvdbv3Y4ojSvpqWXCZLP/WjoTE0skOTp4LhVUFoGJMYjYQUEfzfah55iY6/KLpWmEbJ
         sCNVYD5e0t5rfAWThDbSSXtjcL60xDbKLoRKb3k7UrIJ7gxm/y8tyeCCqepFIbrRp0X6
         LQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483809; x=1799088609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=mXDfhfOAUdrqga4EyV7yqIeoGlBVTUaHD9aT6MYbKwMNdt6hQEoPEI5X76NQ7tOBzu
         xQv9/3FJ95z+0ocCEGlXyX1vsx2OYO/++jiUgk83V0SakLP1ETZ77fIkzkvAYqnhTSYc
         GoWVePz9IOYgKCjGZZbXm4cZBEgHVZKpHJHCy2MbS0Z2SyOjSpIaqYyAP0/VRIIKMcjC
         UCmmsGPjCdAWexfQn9HlB8Ik/hAx0FlPhJO3DHElgTEUCHZMISL9LGJY5exglDRm4hOg
         eb8OlQT42U3pCkcvZo9Sk00IxmT7bPgCaVNrLeV/R2RPzYUvAOfPJ1yUgHAd6qLkewxu
         dn8A==
X-Forwarded-Encrypted: i=1; AL+hErGodhDsUXylFtkJz8qyBfFePvKLm7xMrtPppLMkUG5dhZVjvcE6+en1C0VKVocaRHh77iP9EhPfDVLp@vger.kernel.org
X-Gm-Message-State: AB4q+uEgt48qNUXnOuUPPKu2aOC10k5QpNEHL+Dl8EJ4bsGMq5ld+eXr
	CO2G39HD33EgodDIK3X1BRQtoich/1a33/iG7u0Nzz8OCJm9Tj+KFa/G
X-Gm-Gg: AZFdTZecjk0ODuOunKI+0QYEh/vge11Y1bYfK2o9f8B85X0UUSPd2DMlVCyHE8uv9c0
	DEAEGLuU7KAc7KEr8OUhTXHguuU4Z2yO71TllIr6vVuW0FfkOvfOtkfCOcVrXbKE0BM01oQ6gsa
	a6uTBvddxtMQg+aBqmHIReFzDTckuI4fRS6gCE5EyVt0Lwg3arJFPbp/wBM/wF/66mQfsR5Cpgh
	SZ6VFYH5jG8z7cUl8uIuewTCt1z6NBF1cj4HpRdu19NpWxZam7eGryL1MtIhhTdfrmNECLrRths
	Oh6GAIGijMsNyBEXhemXaBHc4b64vfItGHhywJNwGXhUzOwXL4VRM2Biv4JQHq90DgsJQ8GxMFP
	ZbVXGC7PYaNEVS7C+5JsVwv3bBdjw1J2MV2ZK8sf8HVbRqfmuYR98kxUCcpRw4MNM4oMQuQboji
	+nSZEEeOWT0bsxdxwcrW1JYROLMwFCn3ytf+o5CCf0fFidE6zw+RYLDWhgu6Iut5Ri9BZBZaAS+
	+EEzm/QXeEtmKN358SSEk5iTPvyx185rc6bZlkFLnURxKK9E0inljNchs+OEnHmTVmuZ69T1aHT
	JqlSCTSaX3SwzpzwCFJPoE3jslMrdGR19vULgw82EA1tZLrazBcl6JvD8T/x3LHR68TPRmLq1Wb
	QTDUNxFzkxMbj
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id a92af1059eb24-1c9adab7401mr20567233c88.0.1798483809154;
        Mon, 28 Dec 2026 10:50:09 -0800 (PST)
Received: from localhost.localdomain ([2402:8100:317b:9d36:1850:db3c:f557:e4ec])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm83138626c88.13.2026.12.28.10.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:50:08 -0800 (PST)
From: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Swati Agarwal <swati.agarwal@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
Subject: [PATCH] arm64: dts: qcom: lemans-evk: Fix swapped secondary USB QMP PHY supplies
Date: Tue, 29 Dec 2026 00:19:27 +0530
Message-ID: <20261228184927.7699-1-shubhamsuryawanshi646@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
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

The QMP PHY expects the vdda-phy supply to be the lower voltage (~0.8V)
and the vdda-pll supply to be the higher voltage (~1.2V). But these two
supplies are swapped for the secondary USB QMP PHY on this board, feeding
1.14V to vdda-phy and 0.72V to vdda-pll.

Commit 932113c3c778 ("arm64: dts: qcom: lemans: Fix swapped USB QMP PHY
vdda-phy/vdda-pll supplies") fixed the same mistake for the primary USB
QMP PHY on this board and for both USB QMP PHYs on the Lemans Ride
boards, but missed the secondary one on this board.

Fix it by swapping the two supplies back, so that both USB QMP PHYs use
the same regulators in the same order.

Found by SiliconScout, a tool I built that compares the QMP PHY supply
voltages of all Qualcomm boards.

Fixes: 224d718f2f6b ("arm64: dts: qcom: lemans-evk: Enable secondary USB controller in host mode")
Assisted-by: Claude:opus-5-6
Signed-off-by: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
---

Notes:
    Compile-tested only, with no new dtc warnings. Not tested on hardware,
    and dtbs_check was not run. In the compiled dtb only these two properties
    change, and they now match the primary USB QMP PHY on this board.

 arch/arm64/boot/dts/qcom/lemans-evk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18..f5fbed755 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -1253,8 +1253,8 @@
 };
 
 &usb_1_qmpphy {
-	vdda-phy-supply = <&vreg_l1c>;
-	vdda-pll-supply = <&vreg_l7a>;
+	vdda-phy-supply = <&vreg_l7a>;
+	vdda-pll-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.47.1.windows.1

