Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038230;
	b=k87OMp0JK4pC/PRLBem4Z7Ab6LXrFf6PRfRKB3Lli2S2eL77WoLICqqvq95fMLvKeKAo
	 V17W357N+oJrTXUiIRAA/nQWsTfxEeSAUdUyThsyyYnwb1sS1VOYCejgqTMEWuCWgmJFh
	 +4JUXBsawPCR1SszYTNgo63a06AchSt/LBVKGrfI+5p3rkb9Uc5qWP2VDs5Trn+wMwONh
	 Vaseb1sL2UNo47q03Y/IPSCIFRqxLDefX9vt56b3vQDRp1rwoH14IwAVQQfyHXM6XvHf8
	 Yd2u2SLrb9m+PQH9rgok0kcEXUuMlhu8UQ+JTG3LYegwykqTYfqikZw0w2YvJiruGug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
	b=v8QMZ6ptR6dm55qc5neEVMNMOp4d4PO2Qf1Ng3vSik5auSR5EBmt/5oN5TRrpUIbctZh
	 n4BgmOx2RzOKPbL+3DYzheOGCLLZcNQTIYXkYNrvYIG8re+NJuojUbA38H25QpGUl31Ve
	 4r59AZlof0P47aDsek+yPJVONYEVuEHhscPDsV2ja1F5ZAFzAIRfr95w3XIXlro5XBqCn
	 LCgZLcVKIseerHUTmHLXqkejZxQMkJPGGAuJKI8+gPyldaABin8vnE1n9QcczsFq5F+U6
	 Mf3YVzl9PHGGqIRURjIBfsviHKJXq1nj89Z2rp+qGPYQEQSb7C+EwsAFa3Wb2z4NPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aakpxYUW;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39000606A698
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39000606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aakpxYUW
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so4092345b3a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796038229; x=1796643029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=aakpxYUWcWMK3ngfuu7S4jO3c2XPwlQm0NPPx4plvNdsXEq3O9b2Mjfa6IG9kaGFP0
         Y1eqsdFjlCMO0ZKkDjiOx3RTRlgYo5PBpWI/ukjytGuJh8m16VwxbZc34lCSoRHKLkEJ
         Nit2NeFU4ZJaXVWGUz+F8Et4HYMYDYJeKvA44=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038229; x=1796643029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=HqZrstrOYiI+GCwb2/X0L7NMzNkE5KOLbC7HFu+cINJ8Pu2tICkPakMDdtVcQYwKxI
         5qS2GH74YlUuplD8GUc3Sy90OYZj5GLqvVJqRSDnY3gm9wgqjqP+be56RP9c+dBE7LzJ
         QLt91yTYwatHKQlO0C83LH7fNJNA4jnl711N8Bh8V1V3rCBdZlN3gaWDDPMY0hA22N2Z
         3FU48z61E+BvmV34+eDnoIfhnlb6o66Ata42+ZuvAxNiruw41oLsQSRSnKZDKBgqgOfH
         kP9fD1GEQZoBXuQR8P7j2zp7sxvalPMEmFGOQy4HPNoOkrWZTu+wiaIl7N5We6zrCO/C
         amTg==
X-Forwarded-Encrypted: i=1; AL+hErGwsQUJH1kRi0RKY8cx8YdHEsvHWGz837rKeNzGan0djVLnv5BDq49lIIOFGKenEXwDeqw3rsSOEVnL@vger.kernel.org
X-Gm-Message-State: APuU4Z/CpcAlVtaH+nxSfqMVRmVQun5kUyVkmrf+dOMsaSuIr/ubD0KN
	uJd8HMq19wqoCqIX1rYiZlxVL6WToa8YIc1Iq3jRsctV/DumoJF5IZIiw63jFGoRfA==
X-Gm-Gg: AZFdTZc0z8ZsidGfIBDIZ9SvNzJ/RvdDS42mQ930mhp024fnhZWOx8wbXjNmfTdDX/C
	TQcL7dqvNPGtOABpxiCz8JTBU5qJKECSgQJ1KNmqQnNGVAvtDSeEepUi5zdStjpb4yPnpPlkIwG
	vcNjTYkOxPPjDn7CMcK7/bOKiOT1qmGr0wgR1yluQo8J0sr/NuUI/QcnvJsMkK481hDrtIHm6Nb
	4N6MvcRqqia4p2WJPSITTBWWLzCchAzp7WySxHL9y50qM3MVIIUkCdpcMPfjv1GifdRtNiZaZ66
	dbhYQZxxUA2wMUFOiAQz8E7BW7gpuNuNRNd8uF8wtM81z4HvdoNVJmiKaJ1Ww7wwUcoP/ZT4GrM
	OWby0Y5POnuNuMROfRYPvbgogTZFzlafhobQ7DeCK7uOV+S+0YXREwHpDuOJb0nTwHECYHILTHV
	2g+0HiiTtCZ4GRp264oZA60oLxnPT/S1fFv4PhfIwhcy6zl4RWMOBOEYV4eCIx2HuRHI/Cj792L
	uS/wfS5x/X2oyks0E0ZItnSlUeQactYwUmyLVsyn2M1KnQyjV7mDFaGCXlgivg7SDeBvbBP1boZ
	qxbNSYRamXd5SC1egdULiP/hUQ8hRdnKHHrh13T9AEw0KnXdpD8AmLx1oOXE
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr30230458b3a.30.1796038229479;
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b6f5:1495:6b7b:77a6])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87285c05fsm17649630b3a.17.2026.11.30.03.30.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
Date: Mon, 30 Nov 2026 19:30:20 +0800
Message-ID: <20261130113021.611298-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Per the USB device DT binding (usb-device.yaml), the reg property of a
child node under a USB host controller specifies the host-controller
port number to which the device is attached. On an xHCI controller,
ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
protocols.

According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
Offset = 1, Count = 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
Offset = 5, Count = 4), paired across connectors C1-C4 as (1, 5),
(2, 6), (3, 7), and (4, 8).

On RB3 Gen 2, the Genesys Logic GL3590 hub enumerates on port 1 of both
root hubs (connector C1), so its SuperSpeed half (usb5e3,625) is on
port 1 and its High-Speed half (usb5e3,610) is on port 5, rather than
ports 2 and 1. With the current values, usb_alloc_dev() (which resolves
root-hub ports via usb_hcd_find_raw_port_number()) associates the
SuperSpeed hub with gl3590_2_0 (hub@1), leaves the High-Speed hub
(port 5) without an of_node, and leaves gl3590_3_0 (hub@2) pointing at
unused SuperSpeed port 2.

Update the unit addresses and reg properties of gl3590_3_0 and
gl3590_2_0 to hub@1 and hub@5, sorted by unit address. Also copy
reset-gpios, pinctrl-0, and pinctrl-names to gl3590_3_0 so both peer
nodes describe the shared hub reset resources (matching the example in
genesys,gl850g.yaml). This also keeps the board working on kernels
where usb_of_get_device_node() does not yet resolve raw root-hub port
numbers and onboard_dev_create_pdevs() scans unmapped ports 1..4 on the
primary root hub (matching hub@1).

This issue was flagged during a review of USB OF raw-port fixes by an
AI coding agent (Antigravity), and verified against the uPD720201
Hardware User's Manual. The patch and commit message were drafted by
the agent and reviewed by me. DTB build- and dt-validate-tested only;
not tested on actual hardware.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
USB OF raw-port fixes have not been posted yet. I'm still working
through corner cases and possible affected platforms / devices.

To test, boot the DTB and verify that both USB 2.0 and 3.0 hubs have
the matching of_node associated with them: hub@5 (usb5e3,610) for the
USB 2.0 hub and hub@1 (usb5e3,625) for the USB 3.0 hub. Onboard USB
device power sequencing should still work as described above, so the
hub should come up correctly. Note that on current kernels without the
USB OF raw-port fix, onboard-usb-dev will probe from hub@1 (usb5e3,625)
and log a harmless dummy-regulator message for vdd12 in addition to vdd.
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..ad7df957b28f 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -925,22 +925,26 @@ usb-controller@0,0 {
 				#size-cells = <0>;
 
 				/* Genesys Logic GL3590 USB Hub Controller */
-				gl3590_2_0: hub@1 {
-					compatible = "usb5e3,610";
+				gl3590_3_0: hub@1 {
+					compatible = "usb5e3,625";
 					reg = <1>;
 					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
 					pinctrl-0 = <&usb_hub_reset_state>;
 					pinctrl-names = "default";
 
-					peer-hub = <&gl3590_3_0>;
+					peer-hub = <&gl3590_2_0>;
 				};
 
-				gl3590_3_0: hub@2 {
-					compatible = "usb5e3,625";
-					reg = <2>;
+				gl3590_2_0: hub@5 {
+					compatible = "usb5e3,610";
+					reg = <5>;
+					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
-					peer-hub = <&gl3590_2_0>;
+					pinctrl-0 = <&usb_hub_reset_state>;
+					pinctrl-names = "default";
+
+					peer-hub = <&gl3590_3_0>;
 				};
 			};
 		};
-- 
2.56.1.839.g22a8290db9-goog

