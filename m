Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862479;
	b=Oz60t6ahFzPzdo9EMt/0s+v5AxsQlq/47hB6Ta5HkHmF6SqY8RCOmyGkPiJXg4YbzBRL
	 vj+QVgDJ2TVK1snqXziaGwCFukuQzOIYB+kXuS6MEFd5yvW27UcBQ6rNxsgMEg/AGj/N8
	 uq0N0KJsevWpmOaiyjiCJnnJkWZEztQOtKS2pCSa6zr8G9Jyq1OxaRWUSNtctYpr9y7Sx
	 9quNFzS8JT0TU36VFDtg1U7slAr8NfUrgxxnL3mysSdA6BFqPp2jJ5LDEK/FuzVZl5LDS
	 TeBR/+eeY4QWMoyfU7HfxUUj6xTVOY8sJ2C1jhU0spl3ToiOD3HUIYt5FEpfofOJWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
	b=W7aC01txVySsZ+qGaxiKvv++8b6RqijcgukdoU+ALlCCQy3xh6KESZBFMi6Cgixbyy+6
	 Uw0Quam7dBqplDJas8WuXf77O3VelTmYFF3oE1YoKG1ZoNDX1VKp/+1XdaY//rREaiBGe
	 w64Etsz6A78Z7FTSxsXpOD8ttgn/4KWnMSccMhcLMZ230YtgQb1I4BTtc3mr7uFMmZDnv
	 ThxquyBwwokxHUqTRx4Ihh3i/YzmraBxW3B3sBoHYUPWVTIIy2u192Xx5ERKZMBb73cyu
	 dU2xxb3wV2rYndL3kZqgL+Aws64zXJleVYU9u0nsdBxm1ytcjNNpPPM2HPGHulqobUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0+uFRpbv;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B2606A33E
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8B2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0+uFRpbv
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5270079a12.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797862476; x=1798467276; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
        b=0+uFRpbvVbGVZbGypZIo6ObpTXXkSsrHR+t33oKm/K29tHMKsO46sEM3vmDHHw2Uh2
         kbqstYxDywLIHKD/pkiYMjqCevjy3qpGFuFsaYnygkzUpdvNMvBCz0J3IPdAKWlm4UJ8
         ZbJp2wBYoBRj4eYE9ppYu+yK/iVmQzkiACnzYMmQwTGo0v8s9wQ+Xp5kmWugN+ykXuE6
         ggS0bVpq5HU6DN6B1xRKk6O2Du2f775oRQzMPgMszrLK8HTJddn87r5jILnAV472uK+/
         JtuhnUdw4h0p9Ic3h5zSvPIB7WLit+E0iyeZOs6ZHn1MW69ypugslVwqAmfeVWISDs6E
         l7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862476; x=1798467276;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
        b=uI+p4qBMMccsZ/rrSP3Gj/zAZieYK6Kjcb2VZLW/zikH3jWfT4gx60CUe2Ka6vUeCU
         rQ0biHQKGZQnh42tm0Ol1MQk84Dnz9q56qmn93nk8+33YiAOPT32HUs7grw0yGoLDhiC
         Nwv7aEMUUnIJ72A9O7zTVNGxCMESEhRgw+Ain/27U/AZWtcfAG8Rl788ahF/LvCHV4RS
         9jbOgIUxsZwE8iapqkUzUsen3yvfJA3djvbEHoCGjVqGSZsEuprvDn3vZX60zA1N0cCE
         v2G1rMKNfkxtCB/hZEsp6FIr6tgaDcEy7DP6NtTPui2E2tKBdHDPQ6jjEF41wQwLQMkR
         Ji8w==
X-Forwarded-Encrypted: i=1; AL+hErFpcNE53514lau63Al9F1WcJb/RFJ+DFqyNwohI8wWEXkQslvwQWV/Hp8q8mCNaxbi8oiL0ZiKV4num@vger.kernel.org
X-Gm-Message-State: AB4q+uFre7MKyNTfty300bF0EQphDglGGkVAksau/yaShZy5bcGTPvWp
	bTRhWtLmVAvYoNce5rvShJUxqLDmZHjqwrC9fDXh3a2cG2RMEjTGyzeb6BEDBu3Df5Q=
X-Gm-Gg: AZFdTZeiywHSKV/ltvTdbHKg4uaASbzStCBIk3DjyEWLF/7FUm9xVbUDHSU5qm3bAqs
	cYPDkjDldC5pb1yYliVMNu90UzdiUiSvzStvlQbNRjWWAHwPWkOdjnp+dwL/BBv8smH8d1XBNeM
	enJ3q3PFJfq6UKEc8QHGIms+zBLGoPtHaYt93ULiwtFZVD6ndcKetFhw/stU3Rq4ye1XjZqa1Yi
	4u5m0XndSlUEOVZDwre7gE0keAxQYKiklEFNsSNmaRWx9Lg4xOFMtdAituvQNeicaQBj+uTIs9N
	AZIy9U8ZZQWqfmOF0hijBO6uapUS1gawMsDOMPsx4MLSQmvUoHYrY59T63rl6KlTowHpOileNgR
	liGY4JpjGDb5TI6SQh9yVQnxC1cuAairozurMB0ch2knhSQWunAPvxkpv+joxeHOSKiE9ojGOQt
	EI4SvkrYP7Vwmy7bvAZFaZAXvQUmz+v9+TctJGDC6dXT1puJiWKOfaK9h8g7suzbt0tJ5yDPcP0
	yYuENNE2aUbMsBj/7WmfverD0T6ML+XwQUAKQ9i4e8w0jKoyd+iuODlyjCU8KltMMUInSx/F06M
	lhXFAM2B9RqCWFELxZb1qvnetr6LSbQ559j0+DkGmvBl5QCulVpVzVaqwGsYTruyuS6dyxuRBHB
	1sAcuP+DJJZgCJCGNn3E=
X-Received: by 2002:a05:6402:2b87:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d0340d31a9mr2277090a12.17.1797862476421;
        Mon, 21 Dec 2026 06:14:36 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf2c8c99c9sm1373724a12.23.2026.12.21.06.14.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:14:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:14:35 +0100
Message-Id: <DNQH23071OLY.3UWZRCTPI0E3X@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Jagadeesh Kona"
 <jagadeesh.kona@oss.qualcomm.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
Cc: "Ajit Pandey" <ajit.pandey@oss.qualcomm.com>, "Imran Shaik"
 <imran.shaik@oss.qualcomm.com>, "Taniya Das" <taniya.das@oss.qualcomm.com>,
 <linux-arm-msm@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
From: "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com> <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>
In-Reply-To: <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>

On Mon Dec 21, 2026 at 2:34 PM CET, Konrad Dybcio wrote:
> On 12/18/26 11:51 AM, Jagadeesh Kona wrote:
>> If MMNoC collapses while the camera titan top GDSC is still enabled,
>> MMNoC can get stuck, causing subsequent bandwidth requests also to
>> fail. Fix this by explicitly voting for MMNoC bandwidth while the
>> camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650=
=20
>> and nord platforms.
>>=20
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
>> Jagadeesh Kona (8):
>>       clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top =
GDSC
>>       clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDS=
C
>>       clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDS=
C
>>       clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>>       arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: nord: Add MMNoC interconnects to camcc
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Please chase down all platforms where this applies, I'm sure
> these aren't the only ones

As a small data point, sm6350 needs this. I plan to upstream this soon
(pending validation of if we can trim down the interconnect path, we
probably don't need all the way to SLAVE_EBI_CH0).

Regards
Luca

[    0.552333] ------------[ cut here ]------------
[    0.552419] titan_top_gdsc status stuck at 'off'
[    0.552459] WARNING: drivers/clk/qcom/gdsc.c:192 at gdsc_toggle_logic+0x=
18c/0x1b0, CPU#6: kworker/u32:2/70
[    0.552595] Modules linked in:
[    0.552639] CPU: 6 UID: 0 PID: 70 Comm: kworker/u32:2 Not tainted 7.4.0-=
rc7-00093-gb22923ee0fa0 #170 PREEMPT(lazy)
[    0.552718] Hardware name: Fairphone 4 (DT)
[    0.552755] Workqueue: events_unbound deferred_probe_work_func
[    0.552820] pstate: 60400005 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=
=3D--)
[    0.552876] pc : gdsc_toggle_logic+0x18c/0x1b0
[    0.552926] lr : gdsc_toggle_logic+0x18c/0x1b0
[    0.552972] sp : ffff80008083b930
[    0.553002] x29: ffff80008083b930 x28: 0000000000000000 x27: 00000000000=
00000
[    0.553069] x26: 0000000000000000 x25: 0000000000000000 x24: ffff000080b=
a8810
[    0.553132] x23: ffffaf49daa622d8 x22: 0000000000000000 x21: 00000000000=
00001
[    0.553192] x20: 0000000000000001 x19: ffffaf49daa61ec0 x18: fffffffffff=
e67e8
[    0.553253] x17: 000000040044ffff x16: 045000f2b5503510 x15: fffffffffff=
e67b8
[    0.553316] x14: 0000000000000000 x13: 6f27207461206b63 x12: 75747320737=
57461
[    0.553378] x11: ffffaf49da964008 x10: 000000000000015f x9 : ffffaf49da9=
64008
[    0.553440] x8 : 3fffffffffffefff x7 : ffffaf49da9bc008 x6 : 00000000000=
0041d
[    0.553502] x5 : 0000000000000160 x4 : 000000000000015f x3 : ffffaf49da9=
63f08
[    0.553563] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff0000809=
fec80
[    0.553626] Call trace:
[    0.553653]  gdsc_toggle_logic+0x18c/0x1b0 (P)
[    0.553707]  gdsc_enable+0x64/0x288
[    0.553753]  _genpd_power_on+0x98/0x154
[    0.553801]  genpd_power_on+0x1e4/0x3c0
[    0.553851]  __genpd_dev_pm_attach+0x13c/0x2a0
[    0.553893]  genpd_dev_pm_attach+0x68/0x80
[    0.553931]  dev_pm_domain_attach+0x2c/0x60
[    0.553979]  platform_probe+0x4c/0xac
[    0.554028]  really_probe+0xbc/0x2c0
[    0.554070]  __driver_probe_device+0x11c/0x180
[    0.554118]  driver_probe_device+0x3c/0x120
[    0.554164]  __device_attach_driver+0xa4/0x108
[    0.554213]  bus_for_each_drv+0x84/0xe4
[    0.554255]  __device_attach+0x9c/0x1a0
[    0.554299]  device_initial_probe+0x54/0x74
[    0.554347]  __bus_probe_device+0x34/0x9c
[    0.554389]  bus_probe_device_deferred+0x2c/0x78
[    0.554436]  deferred_probe_work_func+0x88/0xc0
[    0.554485]  process_one_work+0x198/0x480
[    0.554535]  worker_thread+0x18c/0x2e8
[    0.554580]  kthread+0x120/0x13c
[    0.554619]  ret_from_fork+0x10/0x20
[    0.554660] ---[ end trace 0000000000000000 ]---

diff --git a/arch/arm64/boot/dts/qcom/sm6350.dtsi b/arch/arm64/boot/dts/qco=
m/sm6350.dtsi
index 3d54b3ad6158..35d722d5ba3a 100644
--- a/arch/arm64/boot/dts/qcom/sm6350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6350.dtsi
@@ -2565,6 +2565,8 @@ camcc: clock-controller@ad00000 {
                        #clock-cells =3D <1>;
                        #reset-cells =3D <1>;
                        #power-domain-cells =3D <1>;
+                       interconnects =3D <&mmss_noc MASTER_CAMNOC_HF QCOM_=
ICC_TAG_ALWAYS
+                                        &clk_virt SLAVE_EBI_CH0 QCOM_ICC_T=
AG_ALWAYS>;
                };
=20
                mdss: display-subsystem@ae00000 {
diff --git a/drivers/clk/qcom/camcc-sm6350.c b/drivers/clk/qcom/camcc-sm635=
0.c
index 9a62228c314c..1cc87b8c4ee3 100644
--- a/drivers/clk/qcom/camcc-sm6350.c
+++ b/drivers/clk/qcom/camcc-sm6350.c
@@ -21,6 +21,11 @@ enum {
        DT_BI_TCXO,
 };
=20
+/* Need to match the order of interconnects in DT binding */
+enum {
+       DT_ICC_TOP_GDSC,
+};
+
 enum {
        P_BI_TCXO,
        P_CAMCC_PLL0_OUT_EVEN,
@@ -1761,6 +1766,8 @@ static struct gdsc titan_top_gdsc =3D {
                .name =3D "titan_top_gdsc",
        },
        .pwrsts =3D PWRSTS_OFF_ON,
+       .needs_icc =3D true,
+       .icc_path_index =3D DT_ICC_TOP_GDSC,
 };
=20
 static struct clk_hw *camcc_sm6350_hws[] =3D {

> Konrad


