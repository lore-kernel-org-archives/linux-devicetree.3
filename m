Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117643;
	b=ZpJ4E1JTsuIrYNPUoAhTMQcDBN0H8ioGU2S87oNBEcsMr/Nga8E3dmkpcrspA20VAs+1
	 INL+Ndze4STxX7XFTStesrkzEK7DmkAuMz3ioKnQqEEsIYGVli9XI4mYw/tuZiygoOfKV
	 CGfUMwT+2TETtSnROcNvvKGg6wYRMJaYvuJaDygvslYAxiTZK8n9sUJk0XyxCKzOaBL+r
	 bygERPPfGG3kiMpL00LPvNOunXTjIO9oCvVUbVFbb1eNWGsW4da5rzDwQIaCJdsNK8J9j
	 q21AhftIZeAMjhIAJ1zQtflCnjPQgR33m8ZeY1ZOdAHc2KsrDgALEMcMwGNP71cXGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
	b=uDnKlsNMbcGJvBAPWHvGavcbtX0LTWWS/UJLn+KFhbrLFndOaazSMfPF3mlIE0Xdp8cf
	 nTCBFvyiXWzijKB1Du8nBW0CKR1R+ua7VOE9j4eGdfXbkwjWs5YTcgOsHDZ9T+k4z6N4D
	 95i/DlgjEs1l/dzRSc+35eZ8tVoEyXCTxw6l+cPRVrf5Sh0eBX2K0I84loJpIpFEMQGBl
	 4ol7WN7noXZcggq9LWUUY7+rbYI8MAj0hf0yHbPB1oD4uDydSHJNFwjSPft1i/mSrn+wL
	 Nyg1rPnpsAxSEFbiSRc39UOw6qmNDtWnjTcPt5Rgc9ruPwaGNOjDRh6ct93JWHTfrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GUxA5FGN;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD68606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GUxA5FGN
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2343260f8f.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117641; x=1798722441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=GUxA5FGN+dDMt+Jt8ExEdllp9YQTEuUnz8KG/eBwvmxZof/+Mc/ntbCnsMYawvIyuX
         nZ2ZOPhf9dNDvJIIUKvgSJDmjz+1fMvHOnULjVXDC0cK5z8eR/Ob19s8EO7xSNlV8pVa
         1ghNtJj2Lb4Z39ud9PmpOpGqJAdbKGnSiv4so+1ILBLvD18UXxC9H+yu55K+xS9sD+r9
         baBxxT8lxhGy6tHNdL7MS+Q+17aWYOu/MDgBmemgUzRlYFIirWXIzTsvyDdMtW7A6Ltu
         8CjweAR6/8Z6g9UBIMsrB6P+xvH/r3fWTa4sDJD7+IxfUkFWI1mzXDqoglpi8LZWwT/y
         LNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117641; x=1798722441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=cW1BgvgiVucqPEtErb/zIoVzLtAryjd5NoQSSJEvUYYFOn7B3Wr/61jDH0vun1JRfp
         DxgjcgUwAOWPqpsQpVM6BORKPD+9S33mj6W23RjlxTwE5pAmGaSuDJBMipYlR3f5Nk4Z
         rq+xXAoTIGSN5BBzrmkmoRA1T7/EAV0cjDsycRpaS/1MYPWpJ8hWtbinvVGyibH0mexQ
         Ci0f339U5NDMcM113N5TxVPN38mlElZAF72X/sGD2gZDe+nhtCEMJQ//cx8sELnGfrzd
         jdzVzDMFVrnx6+IYF+3nXYmeqr9CEfmW6NO0z9XO1GLQE5O5hHdsgB+kkiQ1arsL2+gs
         2eJA==
X-Forwarded-Encrypted: i=1; AL+hErHvfWiGfLfQCdwFfcHE2b6DOHbJ5uMI0qGREjtxilh0S9h0nj0zhYlCwi818qvfyhHouv1SUqDlozN2@vger.kernel.org
X-Gm-Message-State: AB4q+uGLXuEKGZkZYqjLjuIwMwdDn8wGSMt0Yk0FbEGVYyAmsrNg8sAE
	a/0mPkHGKSjvSUfNU85IZPPwZbSj8xAdfn15XEXAb3t3WfEz8Hew690l7VMfqGqcSmc=
X-Gm-Gg: AZFdTZciy2DvT0IO+KoLrK3CgBZsy2mx5wX5jWUYnvO4/Gy3Wv49Wd5FkqKeObFgAqi
	G0M42lspaSwC2FcQsCPCB2kg2dfk7JlRa83uDsgkpccMiZkFhfD09kycx2vdyBOZalfHUxCqIcG
	+8xvgbXD21KulfPhmB5cRXvHMv4Tcob+716WHRhvGIjZvVdKHa4RmKJG0yw9vKuyR3KrTZ6mWcj
	XzTasyJXayUAL4PduvBmuLhJCcjGnnVtLVdYNhTd9cNG8zianvUyPgQ7fk3Iws0XJmemoE0iHSo
	oPVANYdkNjKxBz/Z3sZn9cLr+I9uATb+xEnbi0bCo+2yu/2M43ECtdMWLwRKfmROLcAauiU3wV6
	qUbwSz+kxg3GfcthgcEi3FCmdOWNqcQREIQKA1nld2iDIAtcAeJVbxv4Fny5IlU+ThVCT6H+ZOa
	/KbtJ//kRpsuJzY6p+zym/HjNo2x/621SS873khjp+aWeYydJ8UCvMHbETEeIQMahO9o1roCdhj
	ulygBpx5TR00UpCHCK7rSwX4JJr3BAntuntqiSFKzrPEEEOiUXx1I5QbuxvB+PcyC6ATdc4sZr+
	Y6bwTnmZ9Gwjh5M3CezrkFUELS32shhz/Ay3dCxxOk8YY6ZIoflERbZOXeLcXaSHgaax
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9923957f8f.18.1798117641284;
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:51 +0400
Subject: [PATCH 6/6] arm64: dts: rockchip: Add HDMI PHY supplies to Khadas
 Edge 2L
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-6-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZiVt8PM/ELqo/w4R1MMCRa8t8E9icAvDhGRzvRZx38M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrwpTYhsmLD1weX++EC2XQ1nl9Zd6RWQ9audI/5EV
 eDmQ7+1HRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1cxsjw6ylq/cXlS85XPkt9acIyyXlzq9VzNnGubPi94UeSXRh/M7IMHnupQX
 Tngo/PHe3QiCtKV7xwtdQkymah/9/Xnm8S/zcKyYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HDMI/eDP TX PHY on Khadas Edge 2L is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
index 3121a0ba7c7c..41829ccedc7d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
@@ -139,6 +139,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

