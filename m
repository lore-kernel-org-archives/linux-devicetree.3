Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161667;
	b=FxZZei0Cpuv3BzRJ9VRiVKXX3UTFFXk6nqnGr7s+rmZF07Tdvfv1GE4Ed9naIaHSXJr3
	 4zLfkr5/KAaJV7Si3a+j/E5178dJQdshKmWTH6+Is1Elx28All/7tyDrKo4VqQf2N211A
	 kbs18uPeUpJmDffefgsH7geMZ7E2BgEk3BrhdbbX7qn3VW0PUDA6HsJioAdLsh4K0SUsr
	 Rk/CQM5v2GKt3Z5sRzgTVDuNMRND3984UTUkSzJ40eLc+yTAL753LtARnMAiu489KaH+B
	 Jtw3XNhru96aKV4JEz46PrhZWPKBWmQQHJ0JrMhE42V+MQKfrYeY0uM7EaotrshxIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
	b=liKerysYWhaN4cufQNnfp+rOZ1TwCxRk1OBvVOx+c7JbRnJA3B2LljgfO9Jf852pvLjk
	 Pgett+ZeoMn/T6Wrl8kILRnf/FMN7NhrPAm5Gi9iVJgqBPqYJk0XaTvowJH1Pa5eALP9n
	 gS2WkOXqVs8/BWa4c9LNkunmTVFJ5pxsuIe1NYAtM6QEqNS7bb97zyX/B2uNT/bE3zbTj
	 ROjS0UNsGMHHvmp0d6MCeQNMvYuYBhpIm8T0RDAknBdB09B4Mjuj3ZnfskoacsPo8hrsA
	 GxQS3YcRY2O7Ynj9tE2HzqdwHSQCYLZ0+AJ5j+BwPVV7TtD3P4kx0dB6Fx59Dw80nKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0FXX/YVa";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06ACF606A6B3
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06ACF606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FXX/YVa
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so280134a12.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161664; x=1797766464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=0FXX/YVav2lvJb4FRsESknfy6cZreKlR9oQJaNrzzBWLirm4LxYPwXAWT2J2bl9tkf
         h+cqHkLogYSnT84KQTYUuheCj/H3z5tR28A589YCURSEYAbNL/1H7qZfqMuP8prWngZY
         2EIaNIWtAYh95SeKORuiIoHP2B80I0ms3QONZ636BhgDYAmvrui6H1p/GOfVsaBcsrbL
         QIXkFYa4DkjpRZDIsfZiuK8uxfMiusF0pdx6pL0CpPi/XSuSmpmcKd1mrPoP5MXyZqs0
         eSoJFWx8SLhR8m0bnM3TcLz2aKKrW5E08vhHtx+XN9jSPWq+WI1tuyj/4FG2tt+Ml5Nz
         lh/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161664; x=1797766464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=ghmXFVsoNarTFWt1+ltfWZozEAg4tniIjshVf0QQ0YKqvce9AFvVWk5tR9UPZFDhXi
         +er5138GLw1gPF2+36dQpY6NUeGx1cFqW1lTlEJdgE7nOoZe29agyxEoIu0RP2GdW5Yn
         hpigFlJrNm9BQB5vLZZwnFVXApy+NpP3obWDISrvm4u9Pk9hgYqW7ROsZzMIVhhaV8wV
         8uSpo4HUtKplbo2/jdgqeT4OPxOqE3ExPMBxdctmkLWn660NOBh+nh3yWft2uoX405oG
         MwaY49PTasYZaVWWj4tW6dmXrLml6K09z4/qvY0a9t+TvlbdU5foHiAslt/RPRoGIwyO
         EhfA==
X-Forwarded-Encrypted: i=1; AL+hErFPWAPUKQFza74FAguWsqtvqceo4d5GwE45n8iNNGSXE+8+9Ha6JFO6EauMQPwG2D6fYctTF8ceQu6B@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ2woZ7oZx7t7HSAu7iSbDM1pPOf8+zq6+l/xySRbiTPsXkCr1
	iVzEReS8ISqBt1ueFGsypI5TM0o2G+gG/OV08sEtOCiAjxePGo+1UhL0
X-Gm-Gg: AZFdTZcPPG9F6+At5iwkEkn91YHoeR1gcSSfZVWVNQ+1iyCcPauJI6JuIH5KARcnKRJ
	URga9IxW57OvfRo29OpvMKfrB4TFwNP+VtTvRImPd36LZQLbsz1oDSaLJKF455FOKBIxvnj9XQl
	Lol0blPVGGCYKRD7uUzcAwoJNeDPjEn1Iingl7FJ7KunQ10YC12h3oskPcqoQi4zeHWNOmIaPhP
	VJxCRcfBCMgNsjZdQm7kOWUK4i4aFRCHHkruL0VphwOBptTfGbN9JUmkV2tXMcGhpCw+fd6+omc
	Or2lANTqfb9jnUjN2UZgu9gZC0jtlW4CduJpgPh4aF5OQpYFXYiISr9oBnU2LwwuoYHZhqsANaX
	4g9kp2FwJSpFXwkiVSxVKPiOwbI08iq5Oc0kDlF+uhAp7xHJAzigtQdCWuYGuEYRdM/YofDIrhT
	u+QYkEi88kbDk/3aP8Z37IqF5+FullW1hg5rteMGvVUG0QTiBUyf2SZK2i91mI5GBoFAhmRqDJL
	UNzrCjri4GrfpytdTbXUvVmm/zhkNBM17nvs7zydxvmMwICQ02zYAYH5tdl6HEhOKEG+9lXDQZK
	JUJEGZk5gozQ89T5BagUaDK6IwNvJP0sBFHSVv07KSzu0f0=
X-Received: by 2002:a05:6402:27c7:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c3c214d4f1mr1531673a12.2.1797161664261;
        Sun, 13 Dec 2026 03:34:24 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm387572a12.35.2026.12.13.03.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:23 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Sun, 13 Dec 2026 12:33:38 +0100
Message-ID: <20261213113411.2139181-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 the PMB is reached through a PMC3 keyhole with a
hardware mutex, and the BPCM registers have another layout. Add this
backend and two power domains, one per WLAN slice. Each slice has three
BPCM devices (MAC and two PHYs). They are switched on in the same order
as the vendor code does it.

I could not power them off with direct BPCM writes, zone 0 gets stuck
in the power down sequence. The vendor code uses a PMC firmware command
for this, so I keep the domains always on for now.

The bootloader leaves the domains on, so I could only test the
already-on path. Power up from the off state is not tested.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 172 ++++++++++++++++++++++++++++++++-
 1 file changed, 170 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index 7d6b73e7514b..0ac8170baaa4 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -5,7 +5,10 @@
  */
 
 #include <dt-bindings/soc/bcm-pmb.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -66,6 +69,24 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
+#define PMC3_CONFIG				0x00
+#define  PMC3_CONFIG_NREGS			GENMASK(29, 20)
+#define PMC3_KH_CTRL				0x10
+#define  PMC3_KH_CTRL_START			BIT(31)
+#define  PMC3_KH_CTRL_TIMEOUT			BIT(30)
+#define  PMC3_KH_CTRL_SLAVE_ERR			BIT(29)
+#define  PMC3_KH_CTRL_BUSY			BIT(28)
+#define  PMC3_KH_CTRL_WRITE			BIT(24)
+#define  PMC3_KH_CTRL_BUS			GENMASK(21, 20)
+#define  PMC3_KH_CTRL_ADDR			GENMASK(19, 0)
+#define PMC3_KH_WR_DATA				0x14
+#define PMC3_KH_MUTEX				0x18
+#define PMC3_KH_RD_DATA				0x1c
+
+#define BPCM_PMC3_SR_CONTROL			0x14
+#define BPCM_PMC3_ZONE0				0x80
+#define BPCM_PMC3_ZONE_SIZE			0x20
+
 struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
@@ -73,6 +94,8 @@ struct bcm_pmb_pd_data {
 	int id;
 	u8 bus;
 	u8 device;
+	u8 num_devices;
+	bool always_on;
 };
 
 struct bcm_pmb_data {
@@ -255,6 +278,108 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	return err;
 }
 
+static int bcm_pmb_pmc3_op(struct bcm_pmb *pmb, int bus, u8 device,
+			   int offset, bool write, u32 *val)
+{
+	u32 nregs, addr, ctrl, tmp;
+	int err;
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_MUTEX, tmp,
+					tmp & BIT(0), 0, 1000);
+	if (err)
+		return err;
+
+	nregs = FIELD_GET(PMC3_CONFIG_NREGS, readl(pmb->base + PMC3_CONFIG));
+	addr = device * nregs + offset / 4;
+
+	if (write)
+		writel(*val, pmb->base + PMC3_KH_WR_DATA);
+
+	ctrl = PMC3_KH_CTRL_START | FIELD_PREP(PMC3_KH_CTRL_BUS, bus) |
+	       FIELD_PREP(PMC3_KH_CTRL_ADDR, addr);
+	if (write)
+		ctrl |= PMC3_KH_CTRL_WRITE;
+	writel(ctrl, pmb->base + PMC3_KH_CTRL);
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_CTRL, ctrl,
+					!(ctrl & PMC3_KH_CTRL_BUSY), 0, 1000);
+	if (!err && (ctrl & (PMC3_KH_CTRL_TIMEOUT | PMC3_KH_CTRL_SLAVE_ERR)))
+		err = -EIO;
+	if (!err && !write)
+		*val = readl(pmb->base + PMC3_KH_RD_DATA);
+
+	writel(BIT(0), pmb->base + PMC3_KH_MUTEX);
+
+	return err;
+}
+
+static int bcm_pmb_pmc3_read(struct bcm_pmb *pmb, int bus, u8 device,
+			     int offset, u32 *val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, false, val);
+}
+
+static int bcm_pmb_pmc3_write(struct bcm_pmb *pmb, int bus, u8 device,
+			      int offset, u32 val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, true, &val);
+}
+
+static int bcm_pmb_wait_zone(struct bcm_pmb *pmb, int bus, u8 device,
+			     int zone, u32 mask)
+{
+	int offset = pmb->data->zone0 + zone * pmb->data->zone_size +
+		     BPCM_ZONE_CONTROL;
+	u32 val;
+	int err;
+	int i;
+
+	for (i = 0; i < 1000; i++) {
+		err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
+		if (err)
+			return err;
+		if (val & mask)
+			return 0;
+		usleep_range(10, 20);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int bcm_pmb_power_on_wlan(struct bcm_pmb *pmb,
+				 const struct bcm_pmb_pd_data *data)
+{
+	u32 caps;
+	int err;
+	int i, z;
+
+	for (i = 0; i < data->num_devices; i++) {
+		u8 device = data->device + i;
+
+		err = bcm_pmb_bpcm_read(pmb, data->bus, device,
+					BPCM_CAPABILITIES, &caps);
+		if (err)
+			return err;
+
+		for (z = 0; z < (caps & BPCM_CAP_NUM_ZONES); z++) {
+			err = bcm_pmb_power_on_zone(pmb, data->bus, device, z);
+			if (err)
+				return err;
+			err = bcm_pmb_wait_zone(pmb, data->bus, device, z,
+						BPCM_ZONE_CONTROL_PWR_ON_STATE);
+			if (err)
+				return err;
+		}
+
+		err = bcm_pmb_bpcm_write(pmb, data->bus, device,
+					 pmb->data->sr_control, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 {
 	struct bcm_pmb_pm_domain *pd = container_of(genpd, struct bcm_pmb_pm_domain, genpd);
@@ -270,6 +395,9 @@ static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_on_device(pmb, data->bus, data->device);
 	case BCM_PMB_SATA:
 		return bcm_pmb_power_on_sata(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		return bcm_pmb_power_on_wlan(pmb, data);
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -289,6 +417,10 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_off_zone(pmb, data->bus, data->device, 0);
 	case BCM_PMB_HOST_USB:
 		return bcm_pmb_power_off_device(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		/* Needs the PMC firmware, direct BPCM writes get stuck */
+		return -EBUSY;
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -344,17 +476,35 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 		pd->genpd.power_on = bcm_pmb_power_on;
 		pd->genpd.power_off = bcm_pmb_power_off;
 
-		pm_genpd_init(&pd->genpd, NULL, true);
+		if (e->always_on) {
+			err = bcm_pmb_power_on(&pd->genpd);
+			if (err) {
+				dev_err(dev, "failed to power on %s: %d\n",
+					e->name, err);
+				goto err_remove;
+			}
+			pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+			pm_genpd_init(&pd->genpd, NULL, false);
+		} else {
+			pm_genpd_init(&pd->genpd, NULL, true);
+		}
 		pmb->genpd_onecell_data.domains[e->id] = &pd->genpd;
 	}
 
 	err = of_genpd_add_provider_onecell(dev->of_node, &pmb->genpd_onecell_data);
 	if (err) {
 		dev_err(dev, "failed to add genpd provider: %d\n", err);
-		return err;
+		goto err_remove;
 	}
 
 	return 0;
+
+err_remove:
+	for (e = pmb->data->domains; e->name; e++)
+		if (pmb->genpd_onecell_data.domains[e->id])
+			pm_genpd_remove(pmb->genpd_onecell_data.domains[e->id]);
+
+	return err;
 }
 
 static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
@@ -365,6 +515,14 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ },
 };
 
+static const struct bcm_pmb_pd_data bcm_pmb_bcm47622_domains[] = {
+	{ .name = "wlan0", .id = BCM_PMB_WLAN0, .bus = 0, .device = 5, .num_devices = 3,
+	  .always_on = true, },
+	{ .name = "wlan1", .id = BCM_PMB_WLAN1, .bus = 0, .device = 8, .num_devices = 3,
+	  .always_on = true, },
+	{ },
+};
+
 static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
@@ -379,6 +537,15 @@ static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
 	.sr_control = BPCM_SR_CONTROL,
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm47622_data = {
+	.domains = bcm_pmb_bcm47622_domains,
+	.read = bcm_pmb_pmc3_read,
+	.write = bcm_pmb_pmc3_write,
+	.zone0 = BPCM_PMC3_ZONE0,
+	.zone_size = BPCM_PMC3_ZONE_SIZE,
+	.sr_control = BPCM_PMC3_SR_CONTROL,
+};
+
 static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 	.domains = bcm_pmb_bcm63138_domains,
 	.read = bcm_pmb_legacy_read,
@@ -390,6 +557,7 @@ static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm_pmb_bcm47622_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
 	{ },
 };
-- 
2.56.1

